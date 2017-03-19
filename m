From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bevelbar: init at 16.11
Date: Sun, 19 Mar 2017 19:18:54 +0000
Message-ID: <24072.rc106815667@nixpkgs.nixlore.dev>
In-Reply-To: <24072.patch.902e85141ffd@nixpkgs.nixlore.dev>
References: <24072@nixpkgs.nixlore.dev> <24072.patch.902e85141ffd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24072#discussion_r106815667
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/bevelbar/default.nix b/pkgs/applications/window-managers/bevelbar/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  version = "16.11";
> +  repo = "bevelbar";
> +  repoOwner = "vain";
> +
> +  src = fetchurl {
> +    url = "https://github.com/${repoOwner}/${repo}/archive/v${version}.tar.gz";
> +    sha256 = "0pxj54qkw2nsci6x36my47n555d23618h8gzmim4djdyw1yybd0n";
> +  };

`fetchFromGitHub` is preferred here
