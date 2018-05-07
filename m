From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase-gui: fix kbfs mount path check
Date: Mon, 07 May 2018 08:28:13 +0000
Message-ID: <40080.c386995944@nixpkgs.nixlore.dev>
In-Reply-To: <40080@nixpkgs.nixlore.dev>
References: <40080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40080#issuecomment-386995944
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40080&attempt_id=ed0a6285-e4d7-435f-8c42-756bfabfea85)

Attempted: keybase-gui

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/qiz9p527cdg9x3pdv0wsdw7jnyqp30n6-keybase-gui-1.0.44-20180223200436.9a9ccec79
shrinking /nix/store/qiz9p527cdg9x3pdv0wsdw7jnyqp30n6-keybase-gui-1.0.44-20180223200436.9a9ccec79/share/keybase/libnode.so
shrinking /nix/store/qiz9p527cdg9x3pdv0wsdw7jnyqp30n6-keybase-gui-1.0.44-20180223200436.9a9ccec79/share/keybase/libffmpeg.so
shrinking /nix/store/qiz9p527cdg9x3pdv0wsdw7jnyqp30n6-keybase-gui-1.0.44-20180223200436.9a9ccec79/share/keybase/Keybase
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qiz9p527cdg9x3pdv0wsdw7jnyqp30n6-keybase-gui-1.0.44-20180223200436.9a9ccec79/bin
patching script interpreter paths in /nix/store/qiz9p527cdg9x3pdv0wsdw7jnyqp30n6-keybase-gui-1.0.44-20180223200436.9a9ccec79
/nix/store/qiz9p527cdg9x3pdv0wsdw7jnyqp30n6-keybase-gui-1.0.44-20180223200436.9a9ccec79/share/keybase/post_install.sh: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/qiz9p527cdg9x3pdv0wsdw7jnyqp30n6-keybase-gui-1.0.44-20180223200436.9a9ccec79...
/nix/store/qiz9p527cdg9x3pdv0wsdw7jnyqp30n6-keybase-gui-1.0.44-20180223200436.9a9ccec79
```
