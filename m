From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spdlib: init at 3.3.0
Date: Sun, 11 Nov 2018 23:38:54 +0000
Message-ID: <45446.rc232510544@nixpkgs.nixlore.dev>
In-Reply-To: <45446.patch.926bb30c3964@nixpkgs.nixlore.dev>
References: <45446@nixpkgs.nixlore.dev> <45446.patch.926bb30c3964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45446#discussion_r232510544
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/LAStools/default.nix b/pkgs/development/libraries/LAStools/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    sha256 = "117c9csbfwsx424ha695l7d99cswi316k8q338mzk1lxlk8p3xbz";
> +  };
> +
> +  nativeBuildInputs = [cmake];
> +
> +  meta = {
> +    description = "Efficient tools for LiDAR processing.";
> +    homepage = https://www.laszip.org;

Isn't it http://lastools.org?

From their [README](https://github.com/LAStools/LAStools/blob/master/README.txt):

> latest updates:  http://lastools.org
