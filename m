From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Invidious: init
Date: Fri, 30 Aug 2019 16:14:06 +0000
Message-ID: <67664.rc319582414@nixpkgs.nixlore.dev>
In-Reply-To: <67664.patch.82b0737b1f6d@nixpkgs.nixlore.dev>
References: <67664@nixpkgs.nixlore.dev> <67664.patch.82b0737b1f6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67664#discussion_r319582414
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

I got a different hash, and so did ofborg
```suggestion
    sha256 = "1j8cpijgin8p1hhg89pcmls59675rs9vir45dycas30cl4xmh4cn";
```
