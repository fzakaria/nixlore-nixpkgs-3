From: "memberbetty" <memberbetty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] xSDK initialize libraries for the exascale computing project
Date: Tue, 16 Apr 2019 20:59:31 +0000
Message-ID: <59714.rc275990121@nixpkgs.nixlore.dev>
In-Reply-To: <59714.patch.415fbb36d913@nixpkgs.nixlore.dev>
References: <59714@nixpkgs.nixlore.dev> <59714.patch.415fbb36d913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59714#discussion_r275990121
X-GitHub-Login: memberbetty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/hypre/default.nix b/pkgs/development/libraries/science/math/hypre/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    repo = "hypre";
> +    rev = "v${version}";
> +    sha256 = "1gha571flc6q513137q4416hzpzb6qn2b9hlp3swik5150m91bbb";
> +  };
> +
> +  preConfigure = ''
> +    cd src
> +    asdfasdfasdfasdf # intentionally fail build

```suggestion
    false # intentionally fail build
```
