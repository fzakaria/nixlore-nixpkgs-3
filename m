From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc6: 6.4.0 -> 6.5.0
Date: Tue, 30 Oct 2018 13:05:06 +0000
Message-ID: <49455.c434292838@nixpkgs.nixlore.dev>
In-Reply-To: <49455@nixpkgs.nixlore.dev>
References: <49455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49455#issuecomment-434292838
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49455&attempt_id=5e74bd17-26d4-4247-9731-432e2c68a618)

The following builds were skipped because they don't evaluate on x86_64-darwin: pkgsMusl.gcc6

Partial log (click to expand)
```
Cannot nix-instantiate `pkgsMusl.gcc6' because:
error: Musl libc only supports Linux systems.

```
