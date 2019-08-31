From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Invidious: init
Date: Sat, 31 Aug 2019 00:41:58 +0000
Message-ID: <67664.rc319704534@nixpkgs.nixlore.dev>
In-Reply-To: <67664.rc319582414@nixpkgs.nixlore.dev>
References: <67664@nixpkgs.nixlore.dev> <67664.rc319582414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67664#discussion_r319704534
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/invidious/default.nix b/pkgs/servers/invidious/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +crystal.buildCrystalPackage rec {
> +  pname = "invidious";
> +  version = "0.19.1";
> +
> +  src = fetchgit {
> +    url = "https://github.com/omarroth/invidious.git";
> +    rev = version;
> +    sha256 = "026ywx2a32m48lniwln5d54iscmvvc5q6y619aj5wvprwsyyqcz3";

```
[1 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/67805
10 package were build:
bundix cabal2nix crystal2nix dep2nix go2nix nix-prefetch-git nix-prefetch-scripts nix-update-source pypi2nix vgo2nix
```
all green :)
