From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cdimgtools,perlPackages.DataHexdumper: init at 0.3, init at 3.001
Date: Wed, 27 Feb 2019 01:14:05 +0000
Message-ID: <55615.rc260557999@nixpkgs.nixlore.dev>
In-Reply-To: <55615.patch.fdca55e6fe9c@nixpkgs.nixlore.dev>
References: <55615@nixpkgs.nixlore.dev> <55615.patch.fdca55e6fe9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55615#discussion_r260557999
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/cdimgtools/default.nix b/pkgs/tools/cd-dvd/cdimgtools/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  '';
> +
> +  outputs = [ "out" "doc" ];
> +
> +  installTargets = [ "install" "install-doc" ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://repo.or.cz/cdimgtools.git;

Perhaps `https://repo.or.cz/cdimgtools.git/blob_plain/refs/heads/release:/README.html` is better?
