From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tesserocr: init at 2.5.0
Date: Thu, 28 Nov 2019 19:12:58 +0000
Message-ID: <74389.rc351908938@nixpkgs.nixlore.dev>
In-Reply-To: <74389.rc351578638@nixpkgs.nixlore.dev>
References: <74389@nixpkgs.nixlore.dev> <74389.rc351578638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74389#discussion_r351908938
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tesserocr/default.nix b/pkgs/development/python-modules/tesserocr/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  buildInputs = [ leptonica tesseract ];
> +  nativeBuildInputs = [ cython pkg-config ];
> +  propagatedBuildInputs = [ pillow ];
> +
> +  # the package doesn't have any tests.
> +  doCheck = false;

for buildPythonPackage, this is true
