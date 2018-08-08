From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerstat: 0.02.17 -> 0.02.18
Date: Wed, 08 Aug 2018 18:31:26 +0000
Message-ID: <44728.c411506930@nixpkgs.nixlore.dev>
In-Reply-To: <44728@nixpkgs.nixlore.dev>
References: <44728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44728#issuecomment-411506930
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44728&attempt_id=07366462-0c5e-4b75-b02e-fd5f83e8b2af)

The following builds were skipped because they don't evaluate on x86_64-linux: powerstat

Partial log (click to expand)
```
Cannot nix-instantiate `powerstat' because:
GC Warning: Failed to expand heap by 10737418240 bytes
Can't start up: not enough memory

```
