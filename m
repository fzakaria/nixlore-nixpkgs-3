From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add the tychus application
Date: Mon, 26 Nov 2018 02:44:09 +0000
Message-ID: <51047.rc236108929@nixpkgs.nixlore.dev>
In-Reply-To: <51047.patch.b200613f4e33@nixpkgs.nixlore.dev>
References: <51047@nixpkgs.nixlore.dev> <51047.patch.b200613f4e33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51047#discussion_r236108929
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/tychus/default.nix b/pkgs/development/tools/tychus/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +
> +  buildFlags = "--tags release";
> +
> +  meta = {
> +    description = "Command line utility to live-reload your application.";
> +    homepage = https://github.com/devlocker/tychus;
> +    platforms = stdenv.lib.platforms.all;

Please add a `license` field here. Although the package is licensed as `MIT` which is rather permissive we actually want to have packages with a documented license :)
