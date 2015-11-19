From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installation of "hello" fails on Raspberry Pi
Date: Thu, 19 Nov 2015 08:15:27 +0000
Message-ID: <11018.c157985890@nixpkgs.nixlore.dev>
In-Reply-To: <11018@nixpkgs.nixlore.dev>
References: <11018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11018#issuecomment-157985890
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/nix/var/nix/profiles/per-user/pi must be a symlink, not a directory, you've done something wrong during your install, try moving that out of the way and then re-run nix-env
