From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.PDL and dep
Date: Fri, 17 Apr 2020 19:16:17 +0000
Message-ID: <85013.rc410421376@nixpkgs.nixlore.dev>
In-Reply-To: <85013.patch.fb1ff72f7404@nixpkgs.nixlore.dev>
References: <85013@nixpkgs.nixlore.dev> <85013.patch.fb1ff72f7404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85013#discussion_r410421376
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -14762,6 +14762,52 @@ let
>      };
>    };
>  
> +  PDL = buildPerlPackage rec {
> +    pname = "PDL";
> +    version = "2.019";

```suggestion
    version = "2.021";
```
