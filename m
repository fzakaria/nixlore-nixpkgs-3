From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt-box-editor: init at unstable-2019-07-12
Date: Sat, 13 Jul 2019 15:17:36 +0000
Message-ID: <64677.rc303208795@nixpkgs.nixlore.dev>
In-Reply-To: <64677.patch.ffaa9c8c3f5e@nixpkgs.nixlore.dev>
References: <64677@nixpkgs.nixlore.dev> <64677.patch.ffaa9c8c3f5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64677#discussion_r303208795
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qt-box-editor/default.nix b/pkgs/applications/misc/qt-box-editor/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "qt-box-editor";
> +  version = "unstable-2019-07-12";
> +
> +  src = fetchFromGitHub {
> +    owner  = "zdenop";

Please don't vertically align these. This style isn't maintained in nixpkgs
