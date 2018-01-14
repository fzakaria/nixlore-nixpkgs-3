From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gephi: 0.9.1 -> 0.9.2
Date: Sun, 14 Jan 2018 17:09:33 +0000
Message-ID: <33839.r88688741@nixpkgs.nixlore.dev>
In-Reply-To: <33839@nixpkgs.nixlore.dev>
References: <33839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33839#pullrequestreview-88688741
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-linux

```
shrinking RPATHs of ELF executables and libraries in /nix/store/qm3zii1vh415a86q2cwc7fd35bl61f62-gephi-0.9.2
shrinking /nix/store/qm3zii1vh415a86q2cwc7fd35bl61f62-gephi-0.9.2/platform/modules/lib/amd64/linux/libjnidispatch-422.so
shrinking /nix/store/qm3zii1vh415a86q2cwc7fd35bl61f62-gephi-0.9.2/platform/modules/lib/i386/linux/libjnidispatch-422.so
strip is /nix/store/wxn5gn8amxm1w0ikcx4gbs8a17wvss4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qm3zii1vh415a86q2cwc7fd35bl61f62-gephi-0.9.2/bin 
patching script interpreter paths in /nix/store/qm3zii1vh415a86q2cwc7fd35bl61f62-gephi-0.9.2
/nix/store/qm3zii1vh415a86q2cwc7fd35bl61f62-gephi-0.9.2/platform/lib/nbexec: interpreter directive changed from "/bin/sh" to "/nix/store/nkq0n2m4shlbdvdq0qijib5zyzgmn0vq-bash-4.4-p12/bin/sh"
/nix/store/qm3zii1vh415a86q2cwc7fd35bl61f62-gephi-0.9.2/bin/gephi: interpreter directive changed from "/bin/sh" to "/nix/store/nkq0n2m4shlbdvdq0qijib5zyzgmn0vq-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-gephi-0.9.2.drv-0 in /nix/store/qm3zii1vh415a86q2cwc7fd35bl61f62-gephi-0.9.2...
/nix/store/qm3zii1vh415a86q2cwc7fd35bl61f62-gephi-0.9.2
```
