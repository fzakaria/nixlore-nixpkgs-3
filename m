From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.pyezminc: init at 1.2
Date: Fri, 25 May 2018 22:10:24 +0000
Message-ID: <41086.rc191019634@nixpkgs.nixlore.dev>
In-Reply-To: <41086.rc191012794@nixpkgs.nixlore.dev>
References: <41086@nixpkgs.nixlore.dev> <41086.rc191012794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41086#discussion_r191019634
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyezminc/default.nix b/pkgs/development/python-modules/pyezminc/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  doCheck = false;  # e.g., expects test data in /opt
> +
> +  meta = {
> +    homepage = https://github.com/BIC-MNI/pyezminc;
> +    description = "Python API for libminc using EZMINC";
> +    license = stdenv.lib.licenses.gpl2;
> +    maintainers = with stdenv.lib.maintainers; [ bcdarwin ];
> +    platforms = stdenv.lib.platforms.unix;

I don't understand this comment
