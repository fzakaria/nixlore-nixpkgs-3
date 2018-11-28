From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] piexif: 1.0.13 -> 1.1.2 (and bunch of other packages)
Date: Wed, 28 Nov 2018 13:59:48 +0000
Message-ID: <49409.rc237093911@nixpkgs.nixlore.dev>
In-Reply-To: <49409.rc236851700@nixpkgs.nixlore.dev>
References: <49409@nixpkgs.nixlore.dev> <49409.rc236851700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49409#discussion_r237093911
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/remotecv/install_requires.patch b/pkgs/development/python-modules/remotecv/install_requires.patch
> @@ -0,0 +1,16 @@
> [...]
> +     },
> +
> +     install_requires=[
> +-        "argparse>=1.2.1,<1.3.0",
> +-        "pyres>=1.5,<1.6",
> +-        "Pillow>=4.3.0,<5.2.0",
> ++        "pyres>=1.5",
> ++        "Pillow>=4.3.0",

Ah, ok!
