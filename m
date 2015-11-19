From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installation of "hello" fails on Raspberry Pi
Date: Thu, 19 Nov 2015 08:01:10 +0000
Message-ID: <11018.c157983916@nixpkgs.nixlore.dev>
In-Reply-To: <11018@nixpkgs.nixlore.dev>
References: <11018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11018#issuecomment-157983916
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-env -iA nixpkgs.hello` is the correct command, you appear to have something else wrong with your nix profile
what does `ls -lha /nix/var/nix/profiles/per-user/` return?
