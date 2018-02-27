From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwdata: 0.308 -> 0.309
Date: Tue, 27 Feb 2018 03:30:34 +0000
Message-ID: <35727.c368735651@nixpkgs.nixlore.dev>
In-Reply-To: <35727@nixpkgs.nixlore.dev>
References: <35727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35727#issuecomment-368735651
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35727&attempt_id=038cc176-8d56-492f-943f-124aa410619d)

Partial log (click to expand)
```
done
mkdir -p -m 755 /nix/store/534yl4k5l7pl8igdr5lazgbs8nazswi0-hwdata-0.309/lib/modprobe.d
install -m 644 -T blacklist.conf /nix/store/534yl4k5l7pl8igdr5lazgbs8nazswi0-hwdata-0.309/lib/modprobe.d/dist-blacklist.conf
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/534yl4k5l7pl8igdr5lazgbs8nazswi0-hwdata-0.309
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/534yl4k5l7pl8igdr5lazgbs8nazswi0-hwdata-0.309/lib
patching script interpreter paths in /nix/store/534yl4k5l7pl8igdr5lazgbs8nazswi0-hwdata-0.309
checking for references to /build in /nix/store/534yl4k5l7pl8igdr5lazgbs8nazswi0-hwdata-0.309...
/nix/store/534yl4k5l7pl8igdr5lazgbs8nazswi0-hwdata-0.309
```
