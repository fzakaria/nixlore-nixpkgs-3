From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.django-logentry-admin: init at 1.0.4
Date: Wed, 10 Jul 2019 21:29:44 +0000
Message-ID: <64579.rc302280483@nixpkgs.nixlore.dev>
In-Reply-To: <64579.patch.19149118afc1@nixpkgs.nixlore.dev>
References: <64579@nixpkgs.nixlore.dev> <64579.patch.19149118afc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64579#discussion_r302280483
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-logentry-admin/default.nix b/pkgs/development/python-modules/django-logentry-admin/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    inherit pname version;
> +    sha256 = "1xpqfr02n365vvriamz5a0a90ax2cnvfa1nkl6ai2gawdcaglcq0";
> +  };
> +
> +  # too complicated to setup, requires a running django instance
> +  doCheck = false;
> +
> +  # checkInputs = [ tox ];

i would just remove this if it's relevant.
```suggestion
```
