From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tintin: 2.01.1 -> 2.01.4
Date: Wed, 28 Feb 2018 04:45:25 +0000
Message-ID: <36059.c369120226@nixpkgs.nixlore.dev>
In-Reply-To: <36059@nixpkgs.nixlore.dev>
References: <36059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36059#issuecomment-369120226
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36059&attempt_id=4004ba60-a6cf-4ce6-9ad9-4d19e4fc6db5)

Partial log (click to expand)
```
clang -Wall  -D_GNU_SOURCE -DHAVE_CONFIG_H     -o tt++ action.o alias.o files.o help.o highlight.o strhash.o input.o log.o main.o misc.o net.o parse.o path.o update.o history.o tab.o vt102.o terminal.o session.o function.o text.o substitute.o tick.o telopt.o math.o split.o debug.o tinexp.o mapper.o tables.o buffer.o prompt.o class.o  event.o utils.o chat.o macro.o  config.o gag.o variable.o list.o forkpty.o cursor.o memory.o system.o line.o tokenize.o data.o nest.o advertise.o ssl.o port.o -lm -lpcre -lutil -lpthread -lz
installing
install flags: install SHELL=/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash
mkdir -p /nix/store/qwnyb5r53l8pnlwqmwmy97ixkrd3c17b-tintin-2.01.4/bin
cp tt++ /nix/store/qwnyb5r53l8pnlwqmwmy97ixkrd3c17b-tintin-2.01.4/bin
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/qwnyb5r53l8pnlwqmwmy97ixkrd3c17b-tintin-2.01.4/bin
patching script interpreter paths in /nix/store/qwnyb5r53l8pnlwqmwmy97ixkrd3c17b-tintin-2.01.4
/nix/store/qwnyb5r53l8pnlwqmwmy97ixkrd3c17b-tintin-2.01.4
```
