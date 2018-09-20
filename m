From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrapper's handling of @ for response files isn't sound
Date: Thu, 20 Sep 2018 14:56:35 +0000
Message-ID: <46434.c423214929@nixpkgs.nixlore.dev>
In-Reply-To: <46434@nixpkgs.nixlore.dev>
References: <46434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46434#issuecomment-423214929
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So to be clear response files aren't our own invention, but the underlying tools'. Maybe macOS's ld never supported them so this parser ambiguity didn't arise? Not sure what the fix should be.

Alternatively it's possible `'\@blah'` works as an escape already.
