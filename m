From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] facter: 3.11.3 -> 3.11.4
Date: Fri, 31 Aug 2018 02:20:27 +0000
Message-ID: <45836.c417529501@nixpkgs.nixlore.dev>
In-Reply-To: <45836@nixpkgs.nixlore.dev>
References: <45836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45836#issuecomment-417529501
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45836&attempt_id=0bc354eb-8daf-4072-990d-18f47b6ec0b3)

The following builds were skipped because they don't evaluate on x86_64-linux: facter

Partial log (click to expand)
```
Cannot nix-instantiate `facter' because:
GC Warning: Failed to expand heap by 10737418240 bytes
Can't start up: not enough memory

```
