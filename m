From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mbrola: init at 3.0.1h
Date: Sat, 25 Aug 2018 22:20:07 +0000
Message-ID: <45580.rc212810350@nixpkgs.nixlore.dev>
In-Reply-To: <45580.rc212809317@nixpkgs.nixlore.dev>
References: <45580@nixpkgs.nixlore.dev> <45580.rc212809317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45580#discussion_r212810350
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mbrola/default.nix b/pkgs/applications/misc/mbrola/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +	};
> +in
> +
> +stdenv.mkDerivation rec {
> +
> +pname = "mbrola";
> +name = "${pname}-${version}";
> +version = "3.0.1h";

hum i always look at gentoo ebuild https://gitweb.gentoo.org/repo/gentoo.git/tree/app-accessibility/mbrola/mbrola-3.0.1h-r6.ebuild?id=4a409a1ecd75d064e8b471f6131bb1feb83c37a8 . I will look and decide. I'm a bit tired to spend so much time on review and not advanced work.
