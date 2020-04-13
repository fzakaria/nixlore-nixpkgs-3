From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zig: upgrade to 0.6.0
Date: Mon, 13 Apr 2020 22:43:42 +0000
Message-ID: <85183.rc407762141@nixpkgs.nixlore.dev>
In-Reply-To: <85183.patch.24b3158efca8@nixpkgs.nixlore.dev>
References: <85183@nixpkgs.nixlore.dev> <85183.patch.24b3158efca8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85183#discussion_r407762141
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/default.nix b/pkgs/development/compilers/zig/default.nix
> @@ -1,25 +1,47 @@
> [...]
> +  '';
> +
> +  doCheck = true;
> +
>    meta = with stdenv.lib; {
> -    description = "Programming languaged designed for robustness, optimality, and clarity";
> +    description =
> +      "Programming languaged designed for robustness, optimality, and clarity";

```suggestion
      "General-purpose programming language and toolchain for maintaining robust, optimal, and reusable software";
```
