From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsonnet: fix on darwin
Date: Sat, 06 Oct 2018 03:32:08 +0000
Message-ID: <47939.c427542367@nixpkgs.nixlore.dev>
In-Reply-To: <47939@nixpkgs.nixlore.dev>
References: <47939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47939#issuecomment-427542367
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47939&attempt_id=1f16e900-19d0-4a67-961e-38b310ba6bd0)

The following builds were skipped because they don't evaluate on x86_64-darwin: webhook

Partial log (click to expand)
```
Cannot nix-instantiate `webhook' because:
error: attribute 'webhook' in selection path 'webhook' not found

```
