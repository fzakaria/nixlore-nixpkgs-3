From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cyrus-sasl doesnt cross compile
Date: Sun, 18 Nov 2018 21:28:42 +0000
Message-ID: <50539.c439727346@nixpkgs.nixlore.dev>
In-Reply-To: <50539@nixpkgs.nixlore.dev>
References: <50539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50539#issuecomment-439727346
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @dtzWill,

The idea is basically to provide a default value when you are cross compiling. Its actually in the docs.
See the last parameter of AC_TRY_RUN at https://web.mit.edu/gnu/doc/html/autoconf_5.html#SEC44

Prob, they thought nobody is going to cross compile so did not bother to add a cross default value.

Im working on the next bug in the cross compile chain, (libksba). I'll talk to cyrus guys if I get free time.
Meanwhile, I'll be glad if you can make this into the nixpkgs stream.

best.
