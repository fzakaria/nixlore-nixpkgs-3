From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passff-host: init at 1.0.2
Date: Wed, 25 Jul 2018 17:20:52 +0000
Message-ID: <43048.c407831135@nixpkgs.nixlore.dev>
In-Reply-To: <43048@nixpkgs.nixlore.dev>
References: <43048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43048#issuecomment-407831135
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43048&attempt_id=47c9aa43-5bd2-43ca-9cea-d77f8b842c10)

Attempted: passff-host

Partial log (click to expand)
```
sed -e "s/_VERSIONHOLDER_/testing/g" < ./passff.py > ../bin/testing/passff.py
sed -e "s/_VERSIONHOLDER_/testing/g" < ./passff.json > ../bin/testing/passff.json
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nrl4cq0393ia53x2viqml5q6x5yb0m9y-passff-host-1.0.2
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/nrl4cq0393ia53x2viqml5q6x5yb0m9y-passff-host-1.0.2
/nix/store/nrl4cq0393ia53x2viqml5q6x5yb0m9y-passff-host-1.0.2/share/passff-host/passff.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/fwjyk4kylp4adridcp11bw44i2cx5v10-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/nrl4cq0393ia53x2viqml5q6x5yb0m9y-passff-host-1.0.2...
/nix/store/nrl4cq0393ia53x2viqml5q6x5yb0m9y-passff-host-1.0.2
```
