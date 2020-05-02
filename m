From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Init privacyIDEA packages and modules
Date: Sat, 02 May 2020 11:31:59 +0000
Message-ID: <85687.rc418947363@nixpkgs.nixlore.dev>
In-Reply-To: <85687.patch.f1f0e82c5093@nixpkgs.nixlore.dev>
References: <85687@nixpkgs.nixlore.dev> <85687.patch.f1f0e82c5093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85687#discussion_r418947363
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-versioned/default.nix b/pkgs/development/python-modules/flask-versioned/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    sha256 = "1wim9hvx7lxzfg35c0nc7p34j4vw9mzisgijlz4ibgykah4g1y37";
> +  };
> +
> +  propagatedBuildInputs = [ flask ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Flask plugin to rewrite file paths to add version info";
> +    homepage = https://github.com/pilt/flask-versioned;

Please put the URL in the `homepage` field into quotes (RFC45).
