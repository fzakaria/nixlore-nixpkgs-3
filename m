From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilda: 1.3.3 -> 1.4.1
Date: Wed, 28 Feb 2018 17:53:30 +0000
Message-ID: <36058.c369324705@nixpkgs.nixlore.dev>
In-Reply-To: <36058@nixpkgs.nixlore.dev>
References: <36058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36058#issuecomment-369324705
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36058&attempt_id=65af167e-35a2-47f6-b8f4-7d91a12411c1)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/tilda-tilda-1.4.1'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zqxg0hlcjdpjjx9ibngdxvxlrciym1h7-tilda-1.4.1
shrinking /nix/store/zqxg0hlcjdpjjx9ibngdxvxlrciym1h7-tilda-1.4.1/bin/wrapped/tilda
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zqxg0hlcjdpjjx9ibngdxvxlrciym1h7-tilda-1.4.1/bin
patching script interpreter paths in /nix/store/zqxg0hlcjdpjjx9ibngdxvxlrciym1h7-tilda-1.4.1
checking for references to /build in /nix/store/zqxg0hlcjdpjjx9ibngdxvxlrciym1h7-tilda-1.4.1...
/nix/store/zqxg0hlcjdpjjx9ibngdxvxlrciym1h7-tilda-1.4.1
```
