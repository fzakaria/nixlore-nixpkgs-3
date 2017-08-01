From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs: refactor needless quoting of homepage meta attribute
Date: Tue, 01 Aug 2017 19:55:07 +0000
Message-ID: <27809.c319478366@nixpkgs.nixlore.dev>
In-Reply-To: <27809@nixpkgs.nixlore.dev>
References: <27809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27809#issuecomment-319478366
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use the following command to check evaluation:
```
nix-env -f . -qaP --meta --json --drv-path --show-trace
```
