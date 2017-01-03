From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: add unstable variant
Date: Tue, 03 Jan 2017 15:16:18 +0000
Message-ID: <21578.c270136615@nixpkgs.nixlore.dev>
In-Reply-To: <21578@nixpkgs.nixlore.dev>
References: <21578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21578#issuecomment-270136615
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not fond of the `callPackage ./generic.nix` style. IMHO it's cleaner to put all variants in one file and use `callPackages` in `all-packages.nix`. See for example https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/sql/postgresql/default.nix.
