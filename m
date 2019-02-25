From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] init pythonPackages.firetv for home-assistant
Date: Mon, 25 Feb 2019 13:21:23 +0000
Message-ID: <56324.rc259818789@nixpkgs.nixlore.dev>
In-Reply-To: <56324.patch.2dad6f4836af@nixpkgs.nixlore.dev>
References: <56324@nixpkgs.nixlore.dev> <56324.patch.2dad6f4836af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56324#discussion_r259818789
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/firetv/default.nix b/pkgs/development/python-modules/firetv/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    pure-python-adb-homeassistant
> +    pycryptodome
> +    pyyaml
> +    rsa
> +  ];
> +
> +  meta = with lib; {
> +    description = "Communicate with an Amazon Fire TV device via ADB over a network.";

```suggestion
    description = "Communicate with an Amazon Fire TV device via ADB over a network";
```
See https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes.
