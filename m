From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtorrentRasterbar: fix build, restructure
Date: Sat, 23 Jun 2018 05:16:22 +0000
Message-ID: <42409.c399632776@nixpkgs.nixlore.dev>
In-Reply-To: <42409@nixpkgs.nixlore.dev>
References: <42409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42409#issuecomment-399632776
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42409&attempt_id=295d1ace-ca9f-4b26-8986-8e808b8b1dfc)

The following builds were skipped because they don't evaluate on aarch64-linux: libtorrent-rasterbar

Partial log (click to expand)
```
Cannot nix-instantiate `libtorrent-rasterbar' because:
error: attribute 'libtorrent-rasterbar' in selection path 'libtorrent-rasterbar' not found

```
