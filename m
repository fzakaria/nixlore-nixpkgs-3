From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] enlightenment: 0.22.3 -> 0.22.4
Date: Thu, 30 Aug 2018 17:01:18 +0000
Message-ID: <45788.c417392646@nixpkgs.nixlore.dev>
In-Reply-To: <45788@nixpkgs.nixlore.dev>
References: <45788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45788#issuecomment-417392646
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45788&attempt_id=87fb4a0a-ff87-4808-a6d6-4a989932251e)

The following builds were skipped because they don't evaluate on x86_64-linux: enlightenment.enlightenment

Partial log (click to expand)
```
Cannot nix-instantiate `enlightenment.enlightenment' because:
GC Warning: Failed to expand heap by 10737418240 bytes
Can't start up: not enough memory

```
