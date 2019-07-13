From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt-box-editor: init at unstable-2019-07-12
Date: Sat, 13 Jul 2019 20:39:27 +0000
Message-ID: <64677.rc303218230@nixpkgs.nixlore.dev>
In-Reply-To: <64677.rc303208795@nixpkgs.nixlore.dev>
References: <64677@nixpkgs.nixlore.dev> <64677.rc303208795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64677#discussion_r303218230
X-GitHub-Login: costrouc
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

Fixed.
