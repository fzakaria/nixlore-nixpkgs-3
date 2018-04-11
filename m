From: "KingOfThePirates" <KingOfThePirates@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Set man page path correctly
Date: Wed, 11 Apr 2018 19:00:05 +0000
Message-ID: <23601.c380560638@nixpkgs.nixlore.dev>
In-Reply-To: <23601@nixpkgs.nixlore.dev>
References: <23601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23601#issuecomment-380560638
X-GitHub-Login: KingOfThePirates
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know `nix-env -iA nixos.man-old` sets the path to work when installed and puts it back when you uninstall, if this helps. After the install, look in /nix/store/...-man-1.6g/lib/man.conf
