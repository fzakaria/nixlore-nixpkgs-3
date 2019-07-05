From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kustomize: 2.0.3 -> 3.0.0
Date: Fri, 05 Jul 2019 16:35:09 +0000
Message-ID: <64342.rc300743356@nixpkgs.nixlore.dev>
In-Reply-To: <64342.patch.07868b87b75b@nixpkgs.nixlore.dev>
References: <64342@nixpkgs.nixlore.dev> <64342.patch.07868b87b75b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64342#discussion_r300743356
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kustomize/default.nix b/pkgs/development/tools/kustomize/default.nix
> @@ -16,11 +17,12 @@ buildGoPackage rec {
> [...]
>    src = fetchFromGitHub {
> -    sha256 = "1dfkpx9rllj1bzm5f52bx404kdds3zx1h38yqri9ha3p3pcb1bbb";
> +  sha256 = "1ywppn97gfgrwlq1nrj4kdvrdanq5ahqaa636ynyp9yiv9ibziq6";
>      rev = "v${version}";
>      repo = "kustomize";
>      owner = "kubernetes-sigs";
>    };
> +  modSha256 = "0w8sp73pmj2wqrg7x7z8diglyfq6c6gn9mmck0k1gk90nv7s8rf1";

```suggestion

  modSha256 = "0w8sp73pmj2wqrg7x7z8diglyfq6c6gn9mmck0k1gk90nv7s8rf1";
```
