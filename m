From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-language-server: 0.18.0 -> 0.19.0
Date: Tue, 07 Aug 2018 00:12:22 +0000
Message-ID: <44567.c410891782@nixpkgs.nixlore.dev>
In-Reply-To: <44567@nixpkgs.nixlore.dev>
References: <44567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44567#issuecomment-410891782
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44567&attempt_id=d1cc1de4-45b1-4ef3-8db0-3e47b54cf724)

The following builds were skipped because they don't evaluate on x86_64-darwin: python-language-server

Partial log (click to expand)
```
Cannot nix-instantiate `python-language-server' because:
error: attribute 'python-language-server' in selection path 'python-language-server' not found

```
