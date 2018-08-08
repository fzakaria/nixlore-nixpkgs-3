From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwps: 0.4.9 -> 0.4.10
Date: Wed, 08 Aug 2018 20:08:21 +0000
Message-ID: <44749.c411535433@nixpkgs.nixlore.dev>
In-Reply-To: <44749@nixpkgs.nixlore.dev>
References: <44749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44749#issuecomment-411535433
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44749&attempt_id=b289712b-90e6-48f5-9903-0e3e1e3585f7)

The following builds were skipped because they don't evaluate on x86_64-linux: libwps

Partial log (click to expand)
```
Cannot nix-instantiate `libwps' because:
GC Warning: Failed to expand heap by 10737418240 bytes
Can't start up: not enough memory

```
