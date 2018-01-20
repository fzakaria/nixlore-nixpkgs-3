From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Jupyterhub
Date: Sat, 20 Jan 2018 19:21:25 +0000
Message-ID: <31871.r90312095@nixpkgs.nixlore.dev>
In-Reply-To: <31871@nixpkgs.nixlore.dev>
References: <31871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31871#pullrequestreview-90312095
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: aarch64-linux

```
/build/jupyterhub-0.8.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1aiid8gz93mh27zm46dh6g4xkdmlkn02-python3.6-jupyterhub-0.8.1
strip is /nix/store/jwz859pxqj7sl2dbwvmxkx68jp774izb-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1aiid8gz93mh27zm46dh6g4xkdmlkn02-python3.6-jupyterhub-0.8.1/lib  /nix/store/1aiid8gz93mh27zm46dh6g4xkdmlkn02-python3.6-jupyterhub-0.8.1/bin
patching script interpreter paths in /nix/store/1aiid8gz93mh27zm46dh6g4xkdmlkn02-python3.6-jupyterhub-0.8.1
checking for references to /build in /nix/store/1aiid8gz93mh27zm46dh6g4xkdmlkn02-python3.6-jupyterhub-0.8.1...
wrapping `/nix/store/1aiid8gz93mh27zm46dh6g4xkdmlkn02-python3.6-jupyterhub-0.8.1/bin/jupyterhub'...
wrapping `/nix/store/1aiid8gz93mh27zm46dh6g4xkdmlkn02-python3.6-jupyterhub-0.8.1/bin/jupyterhub-singleuser'...
error: build of '/nix/store/l3yg9vrlsr4mzx3p8s377gd6dc4dr9rq-python2.7-jupyterhub-0.8.1.drv' failed
```
