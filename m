From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packagekit: 1.1.9 -> 1.1.10
Date: Thu, 26 Apr 2018 08:41:48 +0000
Message-ID: <39532.c384561299@nixpkgs.nixlore.dev>
In-Reply-To: <39532@nixpkgs.nixlore.dev>
References: <39532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39532#issuecomment-384561299
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39532&attempt_id=50f50b85-090d-4a10-945a-ff17e9b9c335)

Attempted: packagekit

Partial log (click to expand)
```
shrinking /nix/store/np3c73cyflpcqpl5vdi9j48sfj452wyr-packagekit-1.1.10/lib/packagekit-backend/libpk_backend_test_fail.so
shrinking /nix/store/np3c73cyflpcqpl5vdi9j48sfj452wyr-packagekit-1.1.10/lib/packagekit-backend/libpk_backend_test_nop.so
shrinking /nix/store/np3c73cyflpcqpl5vdi9j48sfj452wyr-packagekit-1.1.10/lib/libpackagekit-glib2.so.18.1.3
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/np3c73cyflpcqpl5vdi9j48sfj452wyr-packagekit-1.1.10/lib  /nix/store/np3c73cyflpcqpl5vdi9j48sfj452wyr-packagekit-1.1.10/libexec  /nix/store/np3c73cyflpcqpl5vdi9j48sfj452wyr-packagekit-1.1.10/bin
patching script interpreter paths in /nix/store/np3c73cyflpcqpl5vdi9j48sfj452wyr-packagekit-1.1.10
/nix/store/np3c73cyflpcqpl5vdi9j48sfj452wyr-packagekit-1.1.10/share/PackageKit/helpers/test_spawn/search-name.sh: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/np3c73cyflpcqpl5vdi9j48sfj452wyr-packagekit-1.1.10/share/PackageKit/pk-upgrade-distro.sh: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/np3c73cyflpcqpl5vdi9j48sfj452wyr-packagekit-1.1.10...
/nix/store/np3c73cyflpcqpl5vdi9j48sfj452wyr-packagekit-1.1.10
```
