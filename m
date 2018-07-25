From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passff-host: init at 1.0.2
Date: Wed, 25 Jul 2018 17:15:39 +0000
Message-ID: <43048.c407829519@nixpkgs.nixlore.dev>
In-Reply-To: <43048@nixpkgs.nixlore.dev>
References: <43048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43048#issuecomment-407829519
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43048&attempt_id=edd0ecf7-70d2-438b-9505-278de949eded)

Attempted: passff-host

Partial log (click to expand)
```
sed -e "s/_VERSIONHOLDER_/testing/g" < ./install_host_app.bat > ../bin/testing/install_host_app.bat
sed -e "s/_VERSIONHOLDER_/testing/g" < ./install_host_app.sh > ../bin/testing/install_host_app.sh
sed -e "s/_VERSIONHOLDER_/testing/g" < ./passff.py > ../bin/testing/passff.py
sed -e "s/_VERSIONHOLDER_/testing/g" < ./passff.json > ../bin/testing/passff.json
installing
post-installation fixup
strip is /nix/store/sixx1lfy97125f6hxymbwn64cb8z62p3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/yjpg2lsrvwinwsc3yycd839kjl6xxzwj-passff-host-1.0.2
/nix/store/yjpg2lsrvwinwsc3yycd839kjl6xxzwj-passff-host-1.0.2/share/passff-host/passff.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/ni1vd2199rf09rm2f6mlw3k3yc8azm94-python3-3.6.6/bin/python3"
/nix/store/yjpg2lsrvwinwsc3yycd839kjl6xxzwj-passff-host-1.0.2
```
