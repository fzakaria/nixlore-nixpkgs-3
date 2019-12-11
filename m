From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pop-gtk-theme: init at 2019-11-13
Date: Wed, 11 Dec 2019 17:00:21 +0000
Message-ID: <75494.rc356719722@nixpkgs.nixlore.dev>
In-Reply-To: <75494.rc356703208@nixpkgs.nixlore.dev>
References: <75494@nixpkgs.nixlore.dev> <75494.rc356703208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75494#discussion_r356719722
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/pop-gtk/default.nix b/pkgs/data/themes/pop-gtk/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "pop-gtk-theme";
> +  version = "3.1.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "pop-os";
> +    repo = "gtk-theme";
> +    rev = "d485d9aa2cf732c691260b29385807ab99b48e03";

Fixed it !
