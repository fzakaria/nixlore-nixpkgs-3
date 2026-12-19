From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zram-generator: use nix-update-script, update Cargo.lock
Date: Sat, 19 Dec 2026 22:42:31 +0000
Message-ID: <604827.rc4990300951@nixpkgs.nixlore.dev>
In-Reply-To: <604827.rc4990257792@nixpkgs.nixlore.dev>
References: <604827@nixpkgs.nixlore.dev> <604827.rc4990257792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604827#discussion_r4990300951
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zr/zram-generator/package.nix b/pkgs/by-name/zr/zram-generator/package.nix

Consider a treewide PR if you end up doing that, as there's likely hundreds of packages which do what I'm going here
