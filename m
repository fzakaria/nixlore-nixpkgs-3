From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pciutils: use standardized equivalent for canonicalize_file_name
Date: Mon, 09 Jul 2018 20:25:52 +0000
Message-ID: <43267.c403608780@nixpkgs.nixlore.dev>
In-Reply-To: <43267@nixpkgs.nixlore.dev>
References: <43267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43267#issuecomment-403608780
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43267&attempt_id=b7391d21-ded5-4291-85fa-dc97bf05af09)

The following builds were skipped because they don't evaluate on x86_64-darwin: pkgsMusl.pciutils

Partial log (click to expand)
```
Cannot nix-instantiate `pkgsMusl.pciutils' because:
[31;1merror:[0m Musl libc only supports Linux systems.

```
