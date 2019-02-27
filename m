From: "hhm0" <hhm0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cdimgtools,perlPackages.DataHexdumper: init at 0.3, init at 3.001
Date: Wed, 27 Feb 2019 02:49:30 +0000
Message-ID: <55615.rc260574988@nixpkgs.nixlore.dev>
In-Reply-To: <55615.rc260558181@nixpkgs.nixlore.dev>
References: <55615@nixpkgs.nixlore.dev> <55615.rc260558181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55615#discussion_r260574988
X-GitHub-Login: hhm0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/cdimgtools/default.nix b/pkgs/tools/cd-dvd/cdimgtools/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  installTargets = [ "install" "install-doc" ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://repo.or.cz/cdimgtools.git;
> +    description = "Tools to inspect and manipulate CD/DVD optical disc images";
> +    license = licenses.gpl2;
> +    maintainers = [ maintainers.hhm ];
> +    platforms = platforms.all;

Set this to linux and mac since there has been packages on both platforms.
