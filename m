From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [18.03] Freeorion : Multiple issues with loading the game.
Date: Sun, 08 Apr 2018 23:42:24 +0000
Message-ID: <38615.c379592206@nixpkgs.nixlore.dev>
In-Reply-To: <38615@nixpkgs.nixlore.dev>
References: <38615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38615#issuecomment-379592206
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is crazy.. After disabling the autosave and playing through 3 turns, I am thrown back at Menu with the same message as in OP "Disconnected from server", and I am thrown back into menu if I try to load the game.

However, I can quit freeorion and then load the game, I can proceed...

The console spills the (almost) same error message, when I am thrown back to menu:
```
terminate called after throwing an instance of 'boost::archive::archive_exception'
  what():  input stream error-Resource temporarily unavailable
```
The difference now is "Resource temporary unavailable" instead of "Success".

I set the "Other" -> "Effects processing" to 1 for client UI and server. Lets see if this fixes anything.

Edit: No, as soon as I load 3rd turn save and then hit next turn, I get to turn 4 and immediately thrown back to menu...
