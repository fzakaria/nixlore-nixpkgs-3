From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] partio: 1.1.0 -> 2018-03-01
Date: Fri, 02 Mar 2018 14:24:33 +0000
Message-ID: <36158.c369934174@nixpkgs.nixlore.dev>
In-Reply-To: <36158@nixpkgs.nixlore.dev>
References: <36158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36158#issuecomment-369934174
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36158&attempt_id=77089e4a-3e5e-44c4-bdf3-7dd4b784a169)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/rsbnm32qmb78zaf6zaay8wp45xyrwwfa-partio-2018-03-01/bin 
patching script interpreter paths in /nix/store/rsbnm32qmb78zaf6zaay8wp45xyrwwfa-partio-2018-03-01
checking for references to /tmp/nix-build-partio-2018-03-01.drv-0 in /nix/store/rsbnm32qmb78zaf6zaay8wp45xyrwwfa-partio-2018-03-01...
shrinking RPATHs of ELF executables and libraries in /nix/store/49ys6a1ra31h99rgppg6wv08v1bq915x-partio-2018-03-01-lib
shrinking /nix/store/49ys6a1ra31h99rgppg6wv08v1bq915x-partio-2018-03-01-lib/lib/libpartio.so
shrinking /nix/store/49ys6a1ra31h99rgppg6wv08v1bq915x-partio-2018-03-01-lib/lib/python2.7/site-packages/_partio.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/49ys6a1ra31h99rgppg6wv08v1bq915x-partio-2018-03-01-lib/lib 
patching script interpreter paths in /nix/store/49ys6a1ra31h99rgppg6wv08v1bq915x-partio-2018-03-01-lib
checking for references to /tmp/nix-build-partio-2018-03-01.drv-0 in /nix/store/49ys6a1ra31h99rgppg6wv08v1bq915x-partio-2018-03-01-lib...
```
