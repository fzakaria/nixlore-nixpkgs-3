From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dipy: init at 1.1.1
Date: Wed, 25 Mar 2020 18:05:40 +0000
Message-ID: <83359.rc398063701@nixpkgs.nixlore.dev>
In-Reply-To: <83359.patch.42cf629738e8@nixpkgs.nixlore.dev>
References: <83359@nixpkgs.nixlore.dev> <83359.patch.42cf629738e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83359#discussion_r398063701
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dipy/default.nix b/pkgs/development/python-modules/dipy/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    owner  = "nipy";
> +    repo   = pname;
> +    rev    = version;  # "1fb90ab8bbec66bdf26c59cc04a90df3cfc88510";
> +    #sha256 = "08sfxb45fvf8g165skwq1ziig98h562jiqp49855yhgv2m5l3icg";
> +    sha256 = "08abx0f4li6ya62ilc59miw4mk6wndizahyylxhgcrpacb6ydw28";
> +  };
> +
> +  buildInputs = [ cython ];

```suggestion
  nativeBuildInputs = [ cython ];
```
