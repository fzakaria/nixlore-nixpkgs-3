From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectre-meltdown-checker: 0.29 -> 0.31
Date: Sun, 14 Jan 2018 22:21:01 +0000
Message-ID: <33869.r88696447@nixpkgs.nixlore.dev>
In-Reply-To: <33869@nixpkgs.nixlore.dev>
References: <33869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33869#pullrequestreview-88696447
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: aarch64-linux

```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/babgh7f2f30jfraicxknx112nk3xx592-spectre-meltdown-checker-0.31
strip is /nix/store/c6qj0j45xizkrx58i65j75a5ysmqhgrs-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/babgh7f2f30jfraicxknx112nk3xx592-spectre-meltdown-checker-0.31/lib  /nix/store/babgh7f2f30jfraicxknx112nk3xx592-spectre-meltdown-checker-0.31/bin
patching script interpreter paths in /nix/store/babgh7f2f30jfraicxknx112nk3xx592-spectre-meltdown-checker-0.31
/nix/store/babgh7f2f30jfraicxknx112nk3xx592-spectre-meltdown-checker-0.31/lib/spectre-meltdown-checker.sh: interpreter directive changed from " /bin/sh" to "/nix/store/b2rfm1s05ria7d00r4p9r7f5lg7llazi-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/babgh7f2f30jfraicxknx112nk3xx592-spectre-meltdown-checker-0.31...
/nix/store/babgh7f2f30jfraicxknx112nk3xx592-spectre-meltdown-checker-0.31
```
