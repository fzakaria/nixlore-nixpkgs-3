From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eolie: init at 0.9.14
Date: Mon, 27 Nov 2017 09:53:30 +0000
Message-ID: <32092.rc153148613@nixpkgs.nixlore.dev>
In-Reply-To: <32092.patch.ca74d62bdd21@nixpkgs.nixlore.dev>
References: <32092@nixpkgs.nixlore.dev> <32092.patch.ca74d62bdd21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32092#discussion_r153148613
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/eolie/default.nix b/pkgs/applications/networking/browsers/eolie/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    python36Packages.pycairo
> +    python36Packages.dateutil
> +    python36Packages.dbus-python
> +    python36Packages.beautifulsoup4
> +    python36Packages.pycrypto
> +    python36Packages.requests
> +
> +    wrapGAppsHook

this would also go to `nativeBuildInputs`.
