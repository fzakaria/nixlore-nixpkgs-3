From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Python: use separate output for tkinter
Date: Thu, 13 Oct 2016 20:06:38 +0000
Message-ID: <19309.c253623747@nixpkgs.nixlore.dev>
In-Reply-To: <19309@nixpkgs.nixlore.dev>
References: <19309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19309#issuecomment-253623747
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh: for quick eval I regularly use

```
nix-env -f . -qaP --meta --json --drv-path --show-trace >/dev/null
```

But one can do `nix-build pkgs/top-level/release.nix -A tarball -Q` to be proper (all Hydra platforms etc.).
