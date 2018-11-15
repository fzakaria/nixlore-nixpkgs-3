From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fasm: init at 1.73.04
Date: Thu, 15 Nov 2018 10:59:51 +0000
Message-ID: <50378.c439001539@nixpkgs.nixlore.dev>
In-Reply-To: <50378@nixpkgs.nixlore.dev>
References: <50378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50378#issuecomment-439001539
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50378&attempt_id=8f56f6c0-5252-45e9-9639-7d3c5d39499c)

The following builds were skipped because they don't evaluate on x86_64-darwin: fasm

Partial log (click to expand)
```
Cannot nix-instantiate `fasm' because:
error: i686 Linux package set can only be used with the x86 family.

```
