From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv: Don't put man pages into `doc` outputs
Date: Mon, 07 Aug 2017 20:31:05 +0000
Message-ID: <27424.rc131755801@nixpkgs.nixlore.dev>
In-Reply-To: <27424.rc131538808@nixpkgs.nixlore.dev>
References: <27424@nixpkgs.nixlore.dev> <27424.rc131538808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27424#discussion_r131755801
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -30,7 +30,7 @@ let self = _self // overrides; _self = with self; {
>        url = "mirror://cpan/authors/id/P/PE/PETDANCE/${name}.tar.gz";
>        sha256 = "0ifbmbfvagfi76i7vjpggs2hrbqqisd14f5zizan6cbdn8dl5z2g";
>      };
> -    outputs = ["out" "doc"];
> +    outputs = ["out" "man"];

I generally agree, just wanted to keep this series as mechanical transformations as possible.
