From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectre-meltdown-checker: init at 0.29
Date: Sun, 14 Jan 2018 15:37:23 +0000
Message-ID: <33858.r88686327@nixpkgs.nixlore.dev>
In-Reply-To: <33858@nixpkgs.nixlore.dev>
References: <33858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33858#pullrequestreview-88686327
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: aarch64-linux

```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y8w212cscygrlcsjc996fa0nyms69hxx-spectre-meltdown-checker-0.29
strip is /nix/store/c6qj0j45xizkrx58i65j75a5ysmqhgrs-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/y8w212cscygrlcsjc996fa0nyms69hxx-spectre-meltdown-checker-0.29/lib  /nix/store/y8w212cscygrlcsjc996fa0nyms69hxx-spectre-meltdown-checker-0.29/bin
patching script interpreter paths in /nix/store/y8w212cscygrlcsjc996fa0nyms69hxx-spectre-meltdown-checker-0.29
/nix/store/y8w212cscygrlcsjc996fa0nyms69hxx-spectre-meltdown-checker-0.29/lib/spectre-meltdown-checker.sh: interpreter directive changed from " /bin/sh" to "/nix/store/b2rfm1s05ria7d00r4p9r7f5lg7llazi-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/y8w212cscygrlcsjc996fa0nyms69hxx-spectre-meltdown-checker-0.29...
/nix/store/y8w212cscygrlcsjc996fa0nyms69hxx-spectre-meltdown-checker-0.29
```
