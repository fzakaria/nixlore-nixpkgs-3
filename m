From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freebayes: 2017-08-23 -> 1.3.1 (2019-06-03)
Date: Thu, 14 Nov 2019 17:24:28 +0000
Message-ID: <73340.rc346445373@nixpkgs.nixlore.dev>
In-Reply-To: <73340.patch.3fc4c6e792b9@nixpkgs.nixlore.dev>
References: <73340@nixpkgs.nixlore.dev> <73340.patch.3fc4c6e792b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73340#discussion_r346445373
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/freebayes/default.nix b/pkgs/applications/science/biology/freebayes/default.nix
> @@ -2,14 +2,14 @@
> [...]
>  
>    src = fetchFromGitHub {
>      name = "freebayes-${version}-src";
>      owner  = "ekg";
>      repo   = "freebayes";
> -    rev    = "8d2b3a060da473e1f4f89be04edfce5cba63f1d3";
> -    sha256 = "0yyrgk2639lz1yvg4jf0ccahnkic31dy77q05pb3i28rjf37v45z";
> +    rev    = "4cde5d32ff745018e0b8ec31e81a71e8bc9ecc6f";

allow for automatic bumps
```suggestion
    rev    = "v${version}";
```
