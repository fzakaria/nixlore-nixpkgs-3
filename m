From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] MAR1D: init at 0.2.0
Date: Thu, 10 Nov 2016 21:05:20 +0000
Message-ID: <20317.rc87485208@nixpkgs.nixlore.dev>
In-Reply-To: <20317.r8097428@nixpkgs.nixlore.dev>
References: <20317@nixpkgs.nixlore.dev> <20317.r8097428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20317#discussion_r87485208
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/MAR1D/default.nix b/pkgs/games/MAR1D/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "MAR1D-${version}";
> +  version = "0.1.0";
> +  width = 30;
> +  mute = false;
> +  effects = false;
> +  sensitivity = 5;
> +  reverseY = false;

These should be options passed into the derivation as arguments.
