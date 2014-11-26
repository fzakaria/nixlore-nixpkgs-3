From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig: don't enable Infinality unconditionally
Date: Wed, 26 Nov 2014 21:02:18 +0000
Message-ID: <5140.c64710094@nixpkgs.nixlore.dev>
In-Reply-To: <5140@nixpkgs.nixlore.dev>
References: <5140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5140#issuecomment-64710094
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only non-trivial (non-config, non-build-system) patch in the bohoomil set is to [fc-cache](https://github.com/bohoomil/fontconfig-ultimate/blob/master/fontconfig_patches/fc-cache.c.patch). All it does is add an option `--really-force` (to complement `-f`). Probably safe to skip? The rest is build system patches, config files (these can be a separate package), and a script to set your Infinality variant (useless with Nix).
