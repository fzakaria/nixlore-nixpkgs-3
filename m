From: "enko" <enko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] apt-dater: init at 1.0.3
Date: Wed, 29 Nov 2017 19:09:00 +0000
Message-ID: <32175.rc153885428@nixpkgs.nixlore.dev>
In-Reply-To: <32175.rc153873710@nixpkgs.nixlore.dev>
References: <32175@nixpkgs.nixlore.dev> <32175.rc153873710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32175#discussion_r153885428
X-GitHub-Login: enko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/apt-dater/default.nix b/pkgs/tools/package-management/apt-dater/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    substituteInPlace configure.ac --replace "/usr/bin/screen" "${screen}/bin/screen"
> +  '';
> +
> +  doCheck = true;
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://www.ibh.de/apt-dater/;
> +    description = "provides an ncurses frontend for managing package updates on a large number of remote hosts using SSH";

I updated the descriptions from https://web.archive.org/web/20160811063553/http://www.ibh.de:80/apt-dater/ (the old homepage)
