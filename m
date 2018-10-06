From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsonnet: fix on darwin
Date: Sat, 06 Oct 2018 03:32:11 +0000
Message-ID: <47939.c427542370@nixpkgs.nixlore.dev>
In-Reply-To: <47939@nixpkgs.nixlore.dev>
References: <47939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47939#issuecomment-427542370
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47939&attempt_id=8458e75b-c9fa-4d41-9f03-51c1f451067f)

The following builds were skipped because they don't evaluate on aarch64-linux: webhook

Partial log (click to expand)
```
Cannot nix-instantiate `webhook' because:
error: attribute 'webhook' in selection path 'webhook' not found

```
