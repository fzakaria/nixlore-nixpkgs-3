From: "apatil" <apatil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcjs not building on nixos-15.09, nixos-unstable or master
Date: Thu, 25 Feb 2016 19:19:00 +0000
Message-ID: <13458.c188938261@nixpkgs.nixlore.dev>
In-Reply-To: <13458@nixpkgs.nixlore.dev>
References: <13458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13458#issuecomment-188938261
X-GitHub-Login: apatil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, there's a different issue on master (8106d61c120355a93f3d7cd20263d7372ddec12d):
```
Dependency HUnit -any: using HUnit-1.3.1.1
Dependency async >=2.0.1 && <2.2: using async-2.1.0
Dependency base >=4.5 && <4.10: using base-4.8.2.0
Dependency constraints >=0.2 && <0.9: using constraints-0.8
Dependency lifted-async -any: using lifted-async-0.8.0.1
Dependency lifted-base ==0.2.*: using lifted-base-0.2.3.6
Dependency monad-control ==1.0.*: using monad-control-1.0.0.5
Dependency mtl -any: using mtl-2.2.1
Dependency tasty -any: using tasty-0.11.0.2
Dependency tasty-hunit ==0.9.*: using tasty-hunit-0.9.2
Dependency tasty-th -any: using tasty-th-0.1.4
Dependency transformers-base ==0.4.*: using transformers-base-0.4.4
SetuConfiguring text-binary-0.2.1...
Dependency base ==4.*: using base-4.8.2.0
Dependency binary -any: using binary-0.7.5.0
Dependency text -any: using text-1.2.2.0
p: The following installed packages are broken because other packages they
depend on are missing. These broken packages must be rebuilt before they can
be used.
package tasty-th-0.1.4 is broken due to missing package
tasty-0.11.0.2-6c3a92c67f840722e758f11a4172e931
builder for ‘/nix/store/5rp8shb7agz4a3ls24lbm32640wrv6qd-lifted-async-0.8.0.1.drv’ failed with exit code 1
```
