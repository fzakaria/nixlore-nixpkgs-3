From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcrackzip: init at 1.0
Date: Wed, 25 Jan 2017 10:41:37 +0000
Message-ID: <21095.rc97751723@nixpkgs.nixlore.dev>
In-Reply-To: <21095.rc92787045@nixpkgs.nixlore.dev>
References: <21095@nixpkgs.nixlore.dev> <21095.rc92787045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21095#discussion_r97751723
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fcrackzip/default.nix b/pkgs/tools/security/fcrackzip/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  name = "fcrackzip-${version}";
> +  version = "1.0";
> +  src = fetchurl {
> +    url = "http://oldhome.schmorp.de/marc/data/${name}.tar.gz";
> +    sha256 = "0l1qsk949vnz18k4vjf3ppq8p497966x4c7f2yx18x8pk35whn2a";
> +  };
> +
> +  patches = [ ./fcrackzip_forkexec.patch ];

If possible could you add a comment above the `patches` line explaining what the patch does?
