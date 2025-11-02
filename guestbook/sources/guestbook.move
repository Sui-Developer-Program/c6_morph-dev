module guestbook::guestbook;

use std::string::String;

const MAX_MESSAGE_LENGTH: u64 = 100;
const EInvalidMessageLength:u64 = 0;

public struct Message has store {
    sender: address,
    message: String,
}

public struct Guestbook has key {
    id: UID,
    number_of_messages: u64,
    messages: vector<Message>,
}

fun init(ctx: &mut TxContext) {
    let guestbook = Guestbook {
        id: object::new(ctx),
        number_of_messages: 0,
        messages: vector::empty(),
    };

    sui::transfer::share_object(guestbook);
}

public fun post_message(guestbook: &mut Guestbook, message: Message) {
    let length = message.message.length();
    assert!(length <= MAX_MESSAGE_LENGTH, EInvalidMessageLength);

    guestbook.number_of_messages = guestbook.number_of_messages + 1;
    guestbook.messages.push_back(message);
}

public fun create_message(message: String, ctx: &TxContext): Message {
    Message {
        sender: ctx.sender(),
        message,
    }
}
