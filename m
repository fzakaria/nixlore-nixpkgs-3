From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npth: 1.5 -> 1.6
Date: Wed, 18 Jul 2018 12:45:46 +0000
Message-ID: <43719.c405917812@nixpkgs.nixlore.dev>
In-Reply-To: <43719@nixpkgs.nixlore.dev>
References: <43719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43719#issuecomment-405917812
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43719&attempt_id=9399f28f-9f89-4acc-9708-979588598953)

Attempted: npth

Partial log (click to expand)
```
make[1]: Leaving directory '/build/npth-1.6'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wc63qa7zhxda932gl80p68gil3jpwqzv-npth-1.6
shrinking /nix/store/wc63qa7zhxda932gl80p68gil3jpwqzv-npth-1.6/lib/libnpth.so.0.1.2
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wc63qa7zhxda932gl80p68gil3jpwqzv-npth-1.6/lib  /nix/store/wc63qa7zhxda932gl80p68gil3jpwqzv-npth-1.6/bin
patching script interpreter paths in /nix/store/wc63qa7zhxda932gl80p68gil3jpwqzv-npth-1.6
/nix/store/wc63qa7zhxda932gl80p68gil3jpwqzv-npth-1.6/bin/npth-config: interpreter directive changed from "/bin/sh" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/wc63qa7zhxda932gl80p68gil3jpwqzv-npth-1.6...
/nix/store/wc63qa7zhxda932gl80p68gil3jpwqzv-npth-1.6
```
