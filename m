From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pykde4: init at 4.14.3
Date: Mon, 20 Nov 2017 06:56:05 +0000
Message-ID: <30985.rc151912817@nixpkgs.nixlore.dev>
In-Reply-To: <30985.rc151873089@nixpkgs.nixlore.dev>
References: <30985@nixpkgs.nixlore.dev> <30985.rc151873089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30985#discussion_r151912817
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pykde4/default.nix b/pkgs/development/python-modules/pykde4/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  propagatedBuildInputs = [ pyqt4 ];
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with stdenv.lib; {
> +    platforms = platforms.linux;
> +    description = "Python bindings for KDE";
> +    license = "GPL";

@ttuegel Done, thanks!
