From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passff-host: init at 1.0.2
Date: Wed, 25 Jul 2018 17:15:48 +0000
Message-ID: <43048.c407829563@nixpkgs.nixlore.dev>
In-Reply-To: <43048@nixpkgs.nixlore.dev>
References: <43048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43048#issuecomment-407829563
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43048&attempt_id=209219e4-01b0-4fc6-aae0-dcb3d16bc8e4)

Attempted: passff-host

Partial log (click to expand)
```
sed -e "s/_VERSIONHOLDER_/testing/g" < ./passff.py > ../bin/testing/passff.py
sed -e "s/_VERSIONHOLDER_/testing/g" < ./passff.json > ../bin/testing/passff.json
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8j75zcskxlrr2a9ivmdswyzai6fl3jaj-passff-host-1.0.2
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/8j75zcskxlrr2a9ivmdswyzai6fl3jaj-passff-host-1.0.2
/nix/store/8j75zcskxlrr2a9ivmdswyzai6fl3jaj-passff-host-1.0.2/share/passff-host/passff.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/3f6sjic6a42pnj83q0v343nl2b74gn0n-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/8j75zcskxlrr2a9ivmdswyzai6fl3jaj-passff-host-1.0.2...
/nix/store/8j75zcskxlrr2a9ivmdswyzai6fl3jaj-passff-host-1.0.2
```
