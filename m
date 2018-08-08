From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql57: 5.7.22 -> 5.7.23
Date: Wed, 08 Aug 2018 19:07:36 +0000
Message-ID: <44740.c411518184@nixpkgs.nixlore.dev>
In-Reply-To: <44740@nixpkgs.nixlore.dev>
References: <44740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44740#issuecomment-411518184
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44740&attempt_id=e2ff33d4-1cf3-4d18-b6e8-f77d275a3f1c)

The following builds were skipped because they don't evaluate on x86_64-linux: mysql57

Partial log (click to expand)
```
Cannot nix-instantiate `mysql57' because:
GC Warning: Failed to expand heap by 10737418240 bytes
Can't start up: not enough memory

```
