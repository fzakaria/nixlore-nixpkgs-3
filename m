From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Booting new installation fails
Date: Wed, 22 Feb 2017 10:54:47 +0000
Message-ID: <23050.c281636006@nixpkgs.nixlore.dev>
In-Reply-To: <23050@nixpkgs.nixlore.dev>
References: <23050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23050#issuecomment-281636006
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ndowens `nixos-rebuild` will also repopulate the empty `/boot/` on nixos. `nixos-install` does the same thing. At some point I just removed `/nix/` completely and rebuild my system with `nixos-install`. So there is no need for manually using `chroot`, which I had to use previously on arch to fix missing kernel drivers.
