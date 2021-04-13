From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: clasp-common-lisp
Date: Tue, 13 Apr 2021 21:21:34 +0000
Message-ID: <47158.c819063219@nixpkgs.nixlore.dev>
In-Reply-To: <47158@nixpkgs.nixlore.dev>
References: <47158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47158#issuecomment-819063219
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

***@***.*** i have the commit bit... ;)

That surely raises my estimate of your chance to add a shell.nix upstream, although maybe you want Windows builds and native-Windows support is missing in Nix. That might be a problem for making it the only build system…

Additionally, hopefully you know what revision is best to package!

Fun fact: even if Clasp has a default.nix, there will still be copy-pasting of that default.nix into Nixpkgs and editing src inside. (And I think even flakes won't save you if you want a version in Nixpkgs proper)

>but jokes aside, i worked substantially on clasp's build process a couple of years ago.
>
>they do remember you. i asked on IRC whether you're one of the #clasp regulars.

Never been one. Met many people at ELS, though.

So if you need to prove interest from a person with a commit bit over here (or additional Quicklisp packages shipped in Nixpkgs)…

>thanks for the offer! i'll tag you whenever there's something relevant.

Sure.
