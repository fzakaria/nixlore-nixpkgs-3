From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rawtherapee: 5.5 -> 5.7
Date: Wed, 13 Nov 2019 17:55:59 +0000
Message-ID: <71765.rc345910096@nixpkgs.nixlore.dev>
In-Reply-To: <71765.patch.5361c5241594@nixpkgs.nixlore.dev>
References: <71765@nixpkgs.nixlore.dev> <71765.patch.5361c5241594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71765#discussion_r345910096
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/rawtherapee/default.nix b/pkgs/applications/graphics/rawtherapee/default.nix
> @@ -1,24 +1,24 @@
> [...]
> -, lensfun
> +, lensfun, librsvg
>  }:
>  
>  stdenv.mkDerivation rec {
> -  version = "5.5";
> +  version = "5.7";
>    name = "rawtherapee-" + version;

```suggestion
  pname = "rawtherapee";
```
Nix will now define name automatically
