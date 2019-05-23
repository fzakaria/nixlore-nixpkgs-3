From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kind: 0.2.1 -> v0.3.0
Date: Thu, 23 May 2019 18:51:45 +0000
Message-ID: <61964.rc287085771@nixpkgs.nixlore.dev>
In-Reply-To: <61964.patch.c0ea072faf9b@nixpkgs.nixlore.dev>
References: <61964@nixpkgs.nixlore.dev> <61964.patch.c0ea072faf9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61964#discussion_r287085771
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kind/default.nix b/pkgs/development/tools/kind/default.nix
> @@ -4,18 +4,19 @@ with stdenv.lib;
>  
>  buildGoPackage rec {
>    name = "kind-${version}";
> -  version = "0.2.1";
> +  version = "v0.3.0";
>  
>    src = fetchFromGitHub {
>      rev    = "${version}";

```suggestion
    rev    = "v${version}";
```
