From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwdata: 0.300 -> 0.308
Date: Sun, 04 Feb 2018 12:33:43 +0000
Message-ID: <34579.c362903452@nixpkgs.nixlore.dev>
In-Reply-To: <34579@nixpkgs.nixlore.dev>
References: <34579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34579#issuecomment-362903452
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34579&attempt_id=none)

Partial log (click to expand)
```
done
mkdir -p -m 755 /nix/store/h234fnqpmskipffk100iz8zi8hrrz5wh-hwdata-0.308/lib/modprobe.d
install -m 644 -T blacklist.conf /nix/store/h234fnqpmskipffk100iz8zi8hrrz5wh-hwdata-0.308/lib/modprobe.d/dist-blacklist.conf
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h234fnqpmskipffk100iz8zi8hrrz5wh-hwdata-0.308
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/h234fnqpmskipffk100iz8zi8hrrz5wh-hwdata-0.308/lib 
patching script interpreter paths in /nix/store/h234fnqpmskipffk100iz8zi8hrrz5wh-hwdata-0.308
checking for references to /tmp/nix-build-hwdata-0.308.drv-0 in /nix/store/h234fnqpmskipffk100iz8zi8hrrz5wh-hwdata-0.308...
/nix/store/h234fnqpmskipffk100iz8zi8hrrz5wh-hwdata-0.308
```
