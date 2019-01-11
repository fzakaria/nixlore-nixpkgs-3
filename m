From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] google-music-scripts: init at 3.0.0
Date: Fri, 11 Jan 2019 03:22:13 +0000
Message-ID: <53782.rc246994315@nixpkgs.nixlore.dev>
In-Reply-To: <53782.rc246967324@nixpkgs.nixlore.dev>
References: <53782@nixpkgs.nixlore.dev> <53782.rc246967324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53782#discussion_r246994315
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/audio-metadata/default.nix b/pkgs/development/python-modules/audio-metadata/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +, more-itertools
> +, pprintpp
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "audio-metadata";
> +  version = "0.2.0";
> +

Thank you! I couldn't figure out how to disable python2.
