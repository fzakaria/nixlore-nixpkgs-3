From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FOSS music trackers packaging effort
Date: Tue, 08 Sep 2020 12:04:55 +0000
Message-ID: <81815.c688822505@nixpkgs.nixlore.dev>
In-Reply-To: <81815@nixpkgs.nixlore.dev>
References: <81815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81815#issuecomment-688822505
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you do me a favour and put

>   [ ] Fix macOS build

under CheeseCutter? I have been meaning to tackle that for awhile but never got around to test it properly and keep forgetting about it.

There's an updated commit on the repo that introduces Darwin-related compilation fixes and the SDL loading module requires some patching on our side to handle our non-standard path straight to the dylib, as opposed to an SDL.framework in the Library.

I'll ~~hopefully~~ remember it and make a PR later this week.
