From: "rybern" <rybern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poretools: init at 0.6.0
Date: Thu, 17 Aug 2017 16:42:33 +0000
Message-ID: <28320.rc133766789@nixpkgs.nixlore.dev>
In-Reply-To: <28320.rc133763179@nixpkgs.nixlore.dev>
References: <28320@nixpkgs.nixlore.dev> <28320.rc133763179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28320#discussion_r133766789
X-GitHub-Login: rybern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/poretools/default.nix b/pkgs/applications/science/biology/poretools/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  pname = "poretools";
> +  version = "0.6.0";
> +  name = "${pname}-${version}";
> +
> +  src = fetchFromGitHub {
> +    repo = pname;
> +    owner = "arq5x";
> +    rev = "e426b1f09e86ac259a00c261c79df91510777407";

The last tag was a couple dozen commits behind, this commit is stable and more up to date
