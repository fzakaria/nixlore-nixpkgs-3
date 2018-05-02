From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorrent-rasterbar: 1.1.6 -> 1.1.7
Date: Wed, 02 May 2018 23:04:19 +0000
Message-ID: <39882.c386148000@nixpkgs.nixlore.dev>
In-Reply-To: <39882@nixpkgs.nixlore.dev>
References: <39882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39882#issuecomment-386148000
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39882&attempt_id=cf7e513e-daa7-4d48-a9da-32ea81a165c6)

The following builds were skipped because they don't evaluate on aarch64-linux: libtorrent-rasterbar

Partial log (click to expand)
```
Cannot nix-instantiate `libtorrent-rasterbar' because:
[31;1merror:[0m attribute 'libtorrent-rasterbar' in selection path 'libtorrent-rasterbar' not found

```
