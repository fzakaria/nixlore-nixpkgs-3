From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bs-platform: fix build on aarch64
Date: Mon, 03 Feb 2020 10:11:56 +0000
Message-ID: <79106.rc374017514@nixpkgs.nixlore.dev>
In-Reply-To: <79106.patch.56dcbc391acc@nixpkgs.nixlore.dev>
References: <79106@nixpkgs.nixlore.dev> <79106.patch.56dcbc391acc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79106#discussion_r374017514
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bs-platform/default.nix b/pkgs/development/compilers/bs-platform/default.nix
> @@ -4,14 +4,14 @@ let
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "BuckleScript";
>      repo = "bucklescript";
> -    rev = "52770839e293ade2bcf187f2639000ca0a9a1d46";
> -    sha256 = "0s7g2zfhshsilv9zyp0246bypg34d294z27alpwz03ws9608yr7k";
> +    rev = "a7f482243fabb38292b81b7bae9cefcb8076237f";
> +    sha256 = "0p0ywb4cjpsrjq0if4s1bsnv9jdycd61r4ryndfzc50gngrpjbqr";

revert checksum:
```suggestion
    sha256 = "0s7g2zfhshsilv9zyp0246bypg34d294z27alpwz03ws9608yr7k";
```
