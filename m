From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectre-meltdown-checker: init at 0.29
Date: Sun, 14 Jan 2018 15:37:53 +0000
Message-ID: <33858.r88686350@nixpkgs.nixlore.dev>
In-Reply-To: <33858@nixpkgs.nixlore.dev>
References: <33858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33858#pullrequestreview-88686350
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-linux

```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3fqzz55dxhnyfph42hlpk5vsf5rywlc1-spectre-meltdown-checker-0.29
strip is /nix/store/wxn5gn8amxm1w0ikcx4gbs8a17wvss4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3fqzz55dxhnyfph42hlpk5vsf5rywlc1-spectre-meltdown-checker-0.29/lib  /nix/store/3fqzz55dxhnyfph42hlpk5vsf5rywlc1-spectre-meltdown-checker-0.29/bin 
patching script interpreter paths in /nix/store/3fqzz55dxhnyfph42hlpk5vsf5rywlc1-spectre-meltdown-checker-0.29
/nix/store/3fqzz55dxhnyfph42hlpk5vsf5rywlc1-spectre-meltdown-checker-0.29/lib/spectre-meltdown-checker.sh: interpreter directive changed from " /bin/sh" to "/nix/store/nkq0n2m4shlbdvdq0qijib5zyzgmn0vq-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-spectre-meltdown-checker-0.29.drv-0 in /nix/store/3fqzz55dxhnyfph42hlpk5vsf5rywlc1-spectre-meltdown-checker-0.29...
/nix/store/3fqzz55dxhnyfph42hlpk5vsf5rywlc1-spectre-meltdown-checker-0.29
```
