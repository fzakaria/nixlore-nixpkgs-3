From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hub: 2.5.0 -> 2.5.1
Date: Fri, 24 Aug 2018 19:57:05 +0000
Message-ID: <45599.c415866290@nixpkgs.nixlore.dev>
In-Reply-To: <45599@nixpkgs.nixlore.dev>
References: <45599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45599#issuecomment-415866290
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45599&attempt_id=6c0ce6c4-e98e-4e19-9933-eb2c51d0e601)

Attempted: gitAndTools.hub

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7hbday8yvnsl9p43p4dsbsddambc5p07-hub-2.5.1-bin
shrinking /nix/store/7hbday8yvnsl9p43p4dsbsddambc5p07-hub-2.5.1-bin/bin/hub
gzipping man pages under /nix/store/7hbday8yvnsl9p43p4dsbsddambc5p07-hub-2.5.1-bin/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7hbday8yvnsl9p43p4dsbsddambc5p07-hub-2.5.1-bin/bin
patching script interpreter paths in /nix/store/7hbday8yvnsl9p43p4dsbsddambc5p07-hub-2.5.1-bin
checking for references to /build in /nix/store/7hbday8yvnsl9p43p4dsbsddambc5p07-hub-2.5.1-bin...
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/7hbday8yvnsl9p43p4dsbsddambc5p07-hub-2.5.1-bin
```
