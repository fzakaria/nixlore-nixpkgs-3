From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc6: 6.4.0 -> 6.5.0
Date: Tue, 30 Oct 2018 12:51:21 +0000
Message-ID: <49455.c434288434@nixpkgs.nixlore.dev>
In-Reply-To: <49455@nixpkgs.nixlore.dev>
References: <49455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49455#issuecomment-434288434
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49455&attempt_id=1221dd76-81ab-4865-9e23-d11c59aa74c7)

The following builds were skipped because they don't evaluate on x86_64-darwin: pkgsMusl.gcc6

Partial log (click to expand)
```
Cannot nix-instantiate `pkgsMusl.gcc6' because:
error: Musl libc only supports Linux systems.

```
