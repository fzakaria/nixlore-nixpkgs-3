From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Thu, 10 Nov 2016 05:05:39 +0000
Message-ID: <16540.rc87329243@nixpkgs.nixlore.dev>
In-Reply-To: <16540.patch.4685bd7853c4@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev> <16540.patch.4685bd7853c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#discussion_r87329243
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/Librpcsvc/default.nix b/pkgs/os-specific/darwin/apple-source-releases/Librpcsvc/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "";
> +    maintainers = with maintainers; [ matthewbauer ];
> +    platforms   = platforms.darwin;
> +    license     = licenses.apsl20;
> +  };

@copumpkin Is it okay if I leave out the description meta? some os-specific/darwin/ have it others don't.
