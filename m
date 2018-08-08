From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oprofile: 1.2.0 -> 1.3.0
Date: Wed, 08 Aug 2018 18:45:52 +0000
Message-ID: <44733.c411511434@nixpkgs.nixlore.dev>
In-Reply-To: <44733@nixpkgs.nixlore.dev>
References: <44733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44733#issuecomment-411511434
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44733&attempt_id=42225541-de6d-4243-bf8f-1afcb1c4fc90)

The following builds were skipped because they don't evaluate on x86_64-linux: oprofile

Partial log (click to expand)
```
Cannot nix-instantiate `oprofile' because:
GC Warning: Failed to expand heap by 10737418240 bytes
Can't start up: not enough memory

```
