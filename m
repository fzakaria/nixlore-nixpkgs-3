From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add Crossfire and Deliantra multiplayer RPG servers
Date: Mon, 07 Sep 2020 21:05:51 +0000
Message-ID: <66415.rc484566844@nixpkgs.nixlore.dev>
In-Reply-To: <66415.rc412468332@nixpkgs.nixlore.dev>
References: <66415@nixpkgs.nixlore.dev> <66415.rc412468332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66415#discussion_r484566844
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/crossfire/crossfire-arch.nix b/pkgs/games/crossfire/crossfire-arch.nix
> @@ -0,0 +1,26 @@
> [...]
> +    url = "http://svn.code.sf.net/p/crossfire/code/arch/trunk/";
> +    sha256 = sha256;
> +    rev = rev;
> +  };
> +
> +  phases = ["unpackPhase" "installPhase"];
> +  installPhase = ''
> +    mkdir -p "$out"

I'm not sure you mean by this.
