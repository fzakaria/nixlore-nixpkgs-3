From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avldrums.lv2: 0.3.0 -> 0.3.1
Date: Tue, 27 Nov 2018 22:21:55 +0000
Message-ID: <51127.c442240381@nixpkgs.nixlore.dev>
In-Reply-To: <51127@nixpkgs.nixlore.dev>
References: <51127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51127#issuecomment-442240381
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51127&attempt_id=b1faea58-333e-4a30-b373-7cbd5ecda0ab)

The following builds were skipped because they don't evaluate on aarch64-linux: avldrums.lv2

Partial log (click to expand)
```
Cannot nix-instantiate `avldrums.lv2' because:
error: attribute 'avldrums' in selection path 'avldrums.lv2' not found

```
