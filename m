From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Sun, 22 Mar 2020 17:46:07 +0000
Message-ID: <61253.rc396121272@nixpkgs.nixlore.dev>
In-Reply-To: <61253.patch.5a5d24b2bd87@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev> <61253.patch.5a5d24b2bd87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#discussion_r396121272
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deeplabcut/default.nix b/pkgs/development/python-modules/deeplabcut/default.nix
> @@ -0,0 +1,126 @@
> [...]
> + };
> +  resnet101 = fetchzip {
> +    url = "http://download.tensorflow.org/models/resnet_v1_101_2016_08_28.tar.gz";
> +    sha256 = "0h7b963px3xma936zysj54c8l930h3jyss7jv0gzbxalvxzq459x";
> + };
> +
> +  nativeBuildInputs = [ setuptools_scm  gzip gnutar];
> +  /* buildInputs = with pkgs; [ tk tcl]; */

Can be removed.
