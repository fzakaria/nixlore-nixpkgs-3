From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bro: 2.5.4 -> 2.5.5
Date: Fri, 31 Aug 2018 05:34:58 +0000
Message-ID: <45844.c417556777@nixpkgs.nixlore.dev>
In-Reply-To: <45844@nixpkgs.nixlore.dev>
References: <45844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45844#issuecomment-417556777
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45844&attempt_id=f1e0cec6-eed6-49d4-9d94-bef3a40891f6)

The following builds were skipped because they don't evaluate on x86_64-linux: bro

Partial log (click to expand)
```
Cannot nix-instantiate `bro' because:
GC Warning: Failed to expand heap by 10737418240 bytes
Can't start up: not enough memory

```
