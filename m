From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libidn: 1.33 -> 1.34
Date: Sun, 01 Apr 2018 13:20:47 +0000
Message-ID: <38290.c377786441@nixpkgs.nixlore.dev>
In-Reply-To: <38290@nixpkgs.nixlore.dev>
References: <38290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38290#issuecomment-377786441
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38290&attempt_id=e3c685b3-1fbd-4ef1-a86d-ef8e9756c3b9)

Attempted: libidn

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/s6y58v133jqd4igds1x6rlhk53wzv9bi-libidn-1.34-info
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/s6y58v133jqd4igds1x6rlhk53wzv9bi-libidn-1.34-info
checking for references to /build in /nix/store/s6y58v133jqd4igds1x6rlhk53wzv9bi-libidn-1.34-info...
shrinking RPATHs of ELF executables and libraries in /nix/store/rw2420bvmfmn176kc3kk2gv5dl5ibahv-libidn-1.34-devdoc
gzipping man pages under /nix/store/rw2420bvmfmn176kc3kk2gv5dl5ibahv-libidn-1.34-devdoc/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/rw2420bvmfmn176kc3kk2gv5dl5ibahv-libidn-1.34-devdoc
checking for references to /build in /nix/store/rw2420bvmfmn176kc3kk2gv5dl5ibahv-libidn-1.34-devdoc...
/nix/store/l1d537dbhjxkrdc15rv3bhv35w9iz76g-libidn-1.34-bin
```
