From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catfish: 1.4.4 -> 1.4.6
Date: Fri, 31 Aug 2018 12:58:59 +0000
Message-ID: <45860.c417656067@nixpkgs.nixlore.dev>
In-Reply-To: <45860@nixpkgs.nixlore.dev>
References: <45860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45860#issuecomment-417656067
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45860&attempt_id=f15ce1d7-91d8-4594-b90c-2f98f11e98f7)

The following builds were skipped because they don't evaluate on x86_64-linux: catfish

Partial log (click to expand)
```
Cannot nix-instantiate `catfish' because:
GC Warning: Failed to expand heap by 10737418240 bytes
Can't start up: not enough memory

```
