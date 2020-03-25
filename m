From: "bram209" <bram209@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swaylock-effects: init at 1.6.0
Date: Wed, 25 Mar 2020 22:31:18 +0000
Message-ID: <81306.rc398210623@nixpkgs.nixlore.dev>
In-Reply-To: <81306.rc396122568@nixpkgs.nixlore.dev>
References: <81306@nixpkgs.nixlore.dev> <81306.rc396122568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81306#discussion_r398210623
X-GitHub-Login: bram209
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/lock-effects.nix b/pkgs/applications/window-managers/sway/lock-effects.nix
> @@ -0,0 +1,35 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "swaylock-effects";
> +  version = "1.6.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "mortie";
> +    repo = "swaylock-effects";
> +    rev = "v${version}";

Changed `version` to `v1.6-0`
