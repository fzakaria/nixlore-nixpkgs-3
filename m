From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alttab: init at 1.4.0
Date: Fri, 10 May 2019 08:59:42 +0000
Message-ID: <61228.rc282802494@nixpkgs.nixlore.dev>
In-Reply-To: <61228.rc282796855@nixpkgs.nixlore.dev>
References: <61228@nixpkgs.nixlore.dev> <61228.rc282796855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61228#discussion_r282802494
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/alttab/default.nix b/pkgs/tools/X11/alttab/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +stdenv.mkDerivation rec {
> +  version = "1.4.0";
> +
> +  name = "alttab-${version}";
> +
> +  src = fetchFromGitHub {
> +    owner = "sagb";
> +    repo = name;

that should work
