From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bombono: init at 1.2.4
Date: Sat, 02 Sep 2017 19:31:17 +0000
Message-ID: <28869.rc136702334@nixpkgs.nixlore.dev>
In-Reply-To: <28869.rc136695378@nixpkgs.nixlore.dev>
References: <28869@nixpkgs.nixlore.dev> <28869.rc136695378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28869#discussion_r136702334
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/bombono/default.nix b/pkgs/applications/video/bombono/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  installPhase = ''
> +    scons install
> +    '';
> +
> +  meta = {
> +    description = "a DVD authoring program for personal computers";
> +    homepage = "http://www.bombono.org/";
> +    license = stdenv.lib.licenses.gpl2;

:o 
fixed
