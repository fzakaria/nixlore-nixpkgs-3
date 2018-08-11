From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crawl: 0.21.1 -> 0.22.0
Date: Sat, 11 Aug 2018 15:51:15 +0000
Message-ID: <44882.c412283615@nixpkgs.nixlore.dev>
In-Reply-To: <44882@nixpkgs.nixlore.dev>
References: <44882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44882#issuecomment-412283615
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44882&attempt_id=1f6ad56a-91b2-4ee9-ba3a-99586e14a2bd)

Attempted: crawl

The following builds were skipped because they don't evaluate on aarch64-linux: crawl-tiles

Partial log (click to expand)
```
Cannot nix-instantiate `crawl-tiles' because:
error: attribute 'crawl-tiles' in selection path 'crawl-tiles' not found

these derivations will be built:
  /nix/store/0w11xajz1mi7nmiwb31ahi8y4hjfhrwg-crawl-0.22.0.drv
waiting for locks or build slots...
/nix/store/dfhzcnc28wqhgxlssryyna007x1irmm9-crawl-0.22.0
```
