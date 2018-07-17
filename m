From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 7.60.0 -> 7.61.0
Date: Tue, 17 Jul 2018 01:49:06 +0000
Message-ID: <43639.c405433421@nixpkgs.nixlore.dev>
In-Reply-To: <43639@nixpkgs.nixlore.dev>
References: <43639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43639#issuecomment-405433421
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43639&attempt_id=887ec742-7df3-4705-9fc5-2b4200473428)

The following builds were skipped because they don't evaluate on x86_64-darwin: pkgsMusl.curl

Partial log (click to expand)
```
Cannot nix-instantiate `pkgsMusl.curl' because:
[31;1merror:[0m Musl libc only supports Linux systems.

```
