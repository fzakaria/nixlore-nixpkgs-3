From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] virtualbox: 5.2.8 -> 5.2.12 (18.03)
Date: Mon, 09 Jul 2018 20:56:46 +0000
Message-ID: <43237.c403617759@nixpkgs.nixlore.dev>
In-Reply-To: <43237@nixpkgs.nixlore.dev>
References: <43237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43237#issuecomment-403617759
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43237&attempt_id=08faa886-6b9a-44b7-b116-09c5092de147)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.virtualbox.simple-gui

Partial log (click to expand)
```
Cannot nix-instantiate `tests.virtualbox.simple-gui' because:
error: attribute 'simple-gui' in selection path 'tests.virtualbox.simple-gui' not found

```
