From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorrent-rasterbar: 1.1.6 -> 1.1.7
Date: Wed, 02 May 2018 23:04:43 +0000
Message-ID: <39882.c386148074@nixpkgs.nixlore.dev>
In-Reply-To: <39882@nixpkgs.nixlore.dev>
References: <39882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39882#issuecomment-386148074
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39882&attempt_id=b5c30a7d-e249-4ffa-9680-494422270675)

The following builds were skipped because they don't evaluate on x86_64-darwin: libtorrent-rasterbar

Partial log (click to expand)
```
Cannot nix-instantiate `libtorrent-rasterbar' because:
error: attribute 'libtorrent-rasterbar' in selection path 'libtorrent-rasterbar' not found

```
