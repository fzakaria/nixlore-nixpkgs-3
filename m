From: "MrMebelMan" <MrMebelMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.django-logentry-admin: init at 1.0.4
Date: Wed, 10 Jul 2019 22:23:22 +0000
Message-ID: <64579.rc302296698@nixpkgs.nixlore.dev>
In-Reply-To: <64579.rc302282794@nixpkgs.nixlore.dev>
References: <64579@nixpkgs.nixlore.dev> <64579.rc302282794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64579#discussion_r302296698
X-GitHub-Login: MrMebelMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-logentry-admin/default.nix b/pkgs/development/python-modules/django-logentry-admin/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1xpqfr02n365vvriamz5a0a90ax2cnvfa1nkl6ai2gawdcaglcq0";
> +  };
> +
> +  # too complicated to setup, requires a running django instance
> +  doCheck = false;

oh... wow :)
not so complicated, after all
