From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.geopy: 1.20 -> unstable-2019-11-10
Date: Tue, 12 Nov 2019 16:38:38 +0000
Message-ID: <73158.rc345315382@nixpkgs.nixlore.dev>
In-Reply-To: <73158.patch.d11137ef90a5@nixpkgs.nixlore.dev>
References: <73158@nixpkgs.nixlore.dev> <73158.patch.d11137ef90a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73158#discussion_r345315382
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geopy/2.nix b/pkgs/development/python-modules/geopy/2.nix
> @@ -0,0 +1,29 @@
> [...]
> +        sha256 = "9419bc90ee6231590c4ae7acf1cf126cefbd0736942da7a6a1436946e80830e2";
> +    };
> +
> +    meta = with stdenv.lib; {
> +        homepage = "https://github.com/geopy/geopy";
> +        description = "Python Geocoding Toolbox";
> +        license = licenses.mit;
> +        maintainers = [ "aceus02@gmail.com" ];

```suggestion
        maintainers = with maintainers; [ GuillaumeDesforges ];
```

Thanks for volunteering :)
Please create an entry for yourself in https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix
