From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xtitle: 0.3 -> 0.4.3
Date: Wed, 28 Feb 2018 18:15:56 +0000
Message-ID: <36097.c369331640@nixpkgs.nixlore.dev>
In-Reply-To: <36097@nixpkgs.nixlore.dev>
References: <36097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36097#issuecomment-369331640
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36097&attempt_id=d7afb27e-61af-432d-9ee2-168d2d363a5a)

Partial log (click to expand)
```
mkdir -p "/nix/store/xx1pcm9w863qf988i4f0cwzj8gk872wn-xtitle-0.4.3/bin"
cp -p xtitle "/nix/store/xx1pcm9w863qf988i4f0cwzj8gk872wn-xtitle-0.4.3/bin"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xx1pcm9w863qf988i4f0cwzj8gk872wn-xtitle-0.4.3
shrinking /nix/store/xx1pcm9w863qf988i4f0cwzj8gk872wn-xtitle-0.4.3/bin/xtitle
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xx1pcm9w863qf988i4f0cwzj8gk872wn-xtitle-0.4.3/bin
patching script interpreter paths in /nix/store/xx1pcm9w863qf988i4f0cwzj8gk872wn-xtitle-0.4.3
checking for references to /build in /nix/store/xx1pcm9w863qf988i4f0cwzj8gk872wn-xtitle-0.4.3...
/nix/store/xx1pcm9w863qf988i4f0cwzj8gk872wn-xtitle-0.4.3
```
