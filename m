From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages: make package set extensible
Date: Sat, 09 May 2020 15:10:05 +0000
Message-ID: <87299.c626190149@nixpkgs.nixlore.dev>
In-Reply-To: <87299@nixpkgs.nixlore.dev>
References: <87299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87299#issuecomment-626190149
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The one rebuild was `ikiwiki`, which uses `perlPackages.override` to pass a modified `pkgs` set into `perl-packages.nix`.

I pushed a new version which passes along the `pkgs` from `perl-modules/default.nix` to `perl-packages.nix` to add that possibility again.
