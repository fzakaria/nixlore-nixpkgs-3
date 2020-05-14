From: "ConradMearns" <ConradMearns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Thu, 14 May 2020 00:46:00 +0000
Message-ID: <63720.c628320379@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-628320379
X-GitHub-Login: ConradMearns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ConradMearns I have the exact same problem. I thought it might have been just me. My nix store appears intact. And my `/nix/var/nix/profiles` directory has my generations so I don't know what's going on. I just have to run `nixos-rebuild switch` when it boots up. I guess I could have that run automatically after boot but that doesn't seem right.

I'm building an image off of the Ubuntu server image for the pi right now, I'm hoping that if I can't fix the reboot problem, then maybe I can at least build an image that has the packages I want...

Still a pain, as I wasn't able to get anything built in QEMU to boot 😥
