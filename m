From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m4rie: init at 20150908
Date: Fri, 13 Apr 2018 16:29:40 +0000
Message-ID: <38797.rc181442529@nixpkgs.nixlore.dev>
In-Reply-To: <38797.rc181157349@nixpkgs.nixlore.dev>
References: <38797@nixpkgs.nixlore.dev> <38797.rc181157349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38797#discussion_r181442529
X-GitHub-Login: timokau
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

```
@nix { "action": "setPhase", "phase": "installCheckPhase" }
running install tests
installcheck flags: SHELL=/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash installcheck
Making installcheck in .
make[1]: Entering directory '/tmp/nix-build-m4rie-20150908.drv-0/source'
make[1]: Nothing to be done for 'installcheck-am'.
make[1]: Leaving directory '/tmp/nix-build-m4rie-20150908.drv-0/source'
Making installcheck in tests
make[1]: Entering directory '/tmp/nix-build-m4rie-20150908.drv-0/source/tests'
make[1]: Nothing to be done for 'installcheck'.
make[1]: Leaving directory '/tmp/nix-build-m4rie-20150908.drv-0/source/tests'
```
