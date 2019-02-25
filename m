From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] init pythonPackages.firetv for home-assistant
Date: Mon, 25 Feb 2019 18:19:58 +0000
Message-ID: <56324.rc259954815@nixpkgs.nixlore.dev>
In-Reply-To: <56324.rc259818789@nixpkgs.nixlore.dev>
References: <56324@nixpkgs.nixlore.dev> <56324.rc259818789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56324#discussion_r259954815
X-GitHub-Login: makefu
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

tbh i just used [python-package-init]( https://github.com/costrouc/nixpkgs-dev-tools/blob/master/python/python-package-init.py ) and never checked for these issues. i will add some changes to avoid a leading punctuation mark.
