From: "kragniz" <kragniz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Go 1.8 segfaults when importing cgo
Date: Wed, 15 Mar 2017 00:09:02 +0000
Message-ID: <23900.c286601245@nixpkgs.nixlore.dev>
In-Reply-To: <23900@nixpkgs.nixlore.dev>
References: <23900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23900#issuecomment-286601245
X-GitHub-Login: kragniz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, this is something up with my global environment, which is where I installed go 1.8 into. If I run:

    $ nix-shell -I nixpkgs=/home/kragniz/git/nixpkgs/ --pure -p go gcc --run "make"

in the project where the issue came from, I don't get the segfault.

Sorry for the noise!
