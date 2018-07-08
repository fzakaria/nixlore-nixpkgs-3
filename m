From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add dnscrypt-proxy2 package.
Date: Sun, 08 Jul 2018 21:11:12 +0000
Message-ID: <43227.c403317503@nixpkgs.nixlore.dev>
In-Reply-To: <43227@nixpkgs.nixlore.dev>
References: <43227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43227#issuecomment-403317503
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43227&attempt_id=3370e0cf-27fc-4fbf-8e4d-a388a8076ae0)

Attempted: dnscrypt-proxy2

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/1acx0cf3flyam6rzyw3wbxns66bsrl2m-dnscrypt-proxy2-2.0.15-bin/bin
patching script interpreter paths in /nix/store/1acx0cf3flyam6rzyw3wbxns66bsrl2m-dnscrypt-proxy2-2.0.15-bin
checking for references to /build in /nix/store/1acx0cf3flyam6rzyw3wbxns66bsrl2m-dnscrypt-proxy2-2.0.15-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/c8d0ydamyzy92x6hc04wkxvs09bb7a9v-dnscrypt-proxy2-2.0.15
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/c8d0ydamyzy92x6hc04wkxvs09bb7a9v-dnscrypt-proxy2-2.0.15
/nix/store/c8d0ydamyzy92x6hc04wkxvs09bb7a9v-dnscrypt-proxy2-2.0.15/share/go/src/github.com/jedisct1/dnscrypt-proxy/vendor/github.com/coreos/go-systemd/test: interpreter directive changed from "/bin/bash -e" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash -e"
/nix/store/c8d0ydamyzy92x6hc04wkxvs09bb7a9v-dnscrypt-proxy2-2.0.15/share/go/src/github.com/jedisct1/dnscrypt-proxy/vendor/github.com/kardianos/service/linux-test-su.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/c8d0ydamyzy92x6hc04wkxvs09bb7a9v-dnscrypt-proxy2-2.0.15...
/nix/store/1acx0cf3flyam6rzyw3wbxns66bsrl2m-dnscrypt-proxy2-2.0.15-bin
```
