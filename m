From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ikos: init at 2.1
Date: Tue, 11 Dec 2018 22:54:23 +0000
Message-ID: <51887.rc240823043@nixpkgs.nixlore.dev>
In-Reply-To: <51887.patch.328fbcff60e9@nixpkgs.nixlore.dev>
References: <51887@nixpkgs.nixlore.dev> <51887.patch.328fbcff60e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51887#discussion_r240823043
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/ikos/default.nix b/pkgs/development/tools/analysis/ikos/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  postBuild = "make doc";
> +
> +  # doCheck = true;
> +
> +  meta = with lib; {
> +    homepage = https://github.com/NASA-SW-VnV/ikos;
> +    description = "IKOS (Inference Kernel for Open Static Analyzers) is a static analyzer for C/C++ based on the theory of Abstract Interpretation";

This is quite long

```suggestion
    description = "Static analyzer for C/C++ based on the theory of Abstract Interpretation";
```
