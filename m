From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Lightgbm
Date: Fri, 24 Nov 2017 20:14:04 +0000
Message-ID: <31954.rc153023456@nixpkgs.nixlore.dev>
In-Reply-To: <31954.rc152738421@nixpkgs.nixlore.dev>
References: <31954@nixpkgs.nixlore.dev> <31954.rc152738421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31954#discussion_r153023456
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lightgbm/default.nix b/pkgs/development/python-modules/lightgbm/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    sha256 = "1f1drk3s9sfhscp3dvsxhrnn2ajhfrn65rz4gwl09lasy2b8s6wh";
> +  };
> +
> +  propagatedBuildInputs = [ numpy scipy scikitlearn ];
> +  buildInputs = [
> +    cmake
> +  ];
> +

I disabled tests and added a comment. The tests don't seem to be included in the pypi distribution. We could build from GitHub if we want the tests?
