From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pshs: 0.3.2 -> 0.3.3
Date: Thu, 15 Mar 2018 09:52:16 +0000
Message-ID: <37086.c373320093@nixpkgs.nixlore.dev>
In-Reply-To: <37086@nixpkgs.nixlore.dev>
References: <37086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37086#issuecomment-373320093
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37086&attempt_id=52fac9ae-2bb8-45f3-954e-2d16cc2c84cd)

Attempted: pshs

Partial log (click to expand)
```
make[1]: Nothing to be done for 'install-data-am'.
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4zllfhlnwyrbdqbg79zk3jxza05cbzf2-pshs-0.3.3
shrinking /nix/store/4zllfhlnwyrbdqbg79zk3jxza05cbzf2-pshs-0.3.3/bin/pshs
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4zllfhlnwyrbdqbg79zk3jxza05cbzf2-pshs-0.3.3/bin
patching script interpreter paths in /nix/store/4zllfhlnwyrbdqbg79zk3jxza05cbzf2-pshs-0.3.3
checking for references to /build in /nix/store/4zllfhlnwyrbdqbg79zk3jxza05cbzf2-pshs-0.3.3...
/nix/store/4zllfhlnwyrbdqbg79zk3jxza05cbzf2-pshs-0.3.3
```
