From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rangev3: 2017-01-30 -> 0.3.5, build and run tests
Date: Thu, 01 Mar 2018 22:19:51 +0000
Message-ID: <36192.c369751138@nixpkgs.nixlore.dev>
In-Reply-To: <36192@nixpkgs.nixlore.dev>
References: <36192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36192#issuecomment-369751138
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36192&attempt_id=b179bcd4-0d1b-4b2e-9f8b-bd5eaecfa267)

Partial log (click to expand)
```
-- Installing: /nix/store/ycgnb5k2n606hx6idhy66f6vnhihvcr5-range-v3-0.3.5/include/range/v3/all.hpp
-- Installing: /nix/store/ycgnb5k2n606hx6idhy66f6vnhihvcr5-range-v3-0.3.5/include/meta
-- Installing: /nix/store/ycgnb5k2n606hx6idhy66f6vnhihvcr5-range-v3-0.3.5/include/meta/meta_fwd.hpp
-- Installing: /nix/store/ycgnb5k2n606hx6idhy66f6vnhihvcr5-range-v3-0.3.5/include/meta/meta.hpp
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ycgnb5k2n606hx6idhy66f6vnhihvcr5-range-v3-0.3.5
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ycgnb5k2n606hx6idhy66f6vnhihvcr5-range-v3-0.3.5/lib 
patching script interpreter paths in /nix/store/ycgnb5k2n606hx6idhy66f6vnhihvcr5-range-v3-0.3.5
checking for references to /tmp/nix-build-range-v3-0.3.5.drv-0 in /nix/store/ycgnb5k2n606hx6idhy66f6vnhihvcr5-range-v3-0.3.5...
```
