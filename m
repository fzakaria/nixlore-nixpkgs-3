From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csxcad: init at 0.6.2
Date: Tue, 07 Apr 2020 18:51:50 +0000
Message-ID: <84644.rc405037616@nixpkgs.nixlore.dev>
In-Reply-To: <84644.patch.7a4b8639e68f@nixpkgs.nixlore.dev>
References: <84644@nixpkgs.nixlore.dev> <84644.patch.7a4b8639e68f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84644#discussion_r405037616
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/csxcad/default.nix b/pkgs/applications/science/electronics/csxcad/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "A C++ library to describe geometrical objects";
> +    homepage = https://github.com/thliebig/CSXCAD;

rfc 45
```suggestion
    homepage = "https://github.com/thliebig/CSXCAD";
```
