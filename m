From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m4rie: init at 20150908
Date: Fri, 13 Apr 2018 08:39:08 +0000
Message-ID: <38797.rc181320891@nixpkgs.nixlore.dev>
In-Reply-To: <38797.rc181157349@nixpkgs.nixlore.dev>
References: <38797@nixpkgs.nixlore.dev> <38797.rc181157349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38797#discussion_r181320891
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/m4rie/default.nix b/pkgs/development/libraries/science/math/m4rie/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  src = fetchFromBitbucket {
> +    owner = "malb";
> +    repo = "m4rie";
> +    rev = "release-${version}";
> +    sha256 = "0r8lv46qx5mkz5kp3ay2jnsp0mbhlqr5z2z220wdk73wdshcznss";
> +  };
> +
> +  doCheck = true;

https://bitbucket.org/malb/m4rie/src/7c41c9a827e5f3831a90a7163e85c9de5892f3d6/INSTALL?at=master&fileviewer=file-view-default#INSTALL-70
