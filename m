From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: locate: `/var/cache/locatedb': No such file or directory
Date: Sun, 25 Jun 2017 21:14:25 +0000
Message-ID: <17397.c310928796@nixpkgs.nixlore.dev>
In-Reply-To: <17397@nixpkgs.nixlore.dev>
References: <17397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17397#issuecomment-310928796
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it's a feature of Nix, that installing a package (via `nix-env -i` or `environment.systemPackages`) won't mess with FS other that in /nix/store and nix profile dir.

You may ask for setup hooks on Nix issue tracker though...
