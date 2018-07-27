From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] grv: 0.1.2 -> 0.2.0
Date: Fri, 27 Jul 2018 13:00:11 +0000
Message-ID: <44137.c408411420@nixpkgs.nixlore.dev>
In-Reply-To: <44137@nixpkgs.nixlore.dev>
References: <44137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44137#issuecomment-408411420
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44137&attempt_id=53edc7f7-cc05-49aa-98ab-3e4ea603efe5)

Attempted: blsd, libgit2_0_27

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/42h31lcpfmfv9fil1pj50v6d0g3rzqiy-blsd-2017-07-27-bin
shrinking /nix/store/42h31lcpfmfv9fil1pj50v6d0g3rzqiy-blsd-2017-07-27-bin/bin/blsd
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/42h31lcpfmfv9fil1pj50v6d0g3rzqiy-blsd-2017-07-27-bin/bin
patching script interpreter paths in /nix/store/42h31lcpfmfv9fil1pj50v6d0g3rzqiy-blsd-2017-07-27-bin
checking for references to /build in /nix/store/42h31lcpfmfv9fil1pj50v6d0g3rzqiy-blsd-2017-07-27-bin...
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
/nix/store/42h31lcpfmfv9fil1pj50v6d0g3rzqiy-blsd-2017-07-27-bin
/nix/store/5m3l3zm5w55yg50kfni7mdslhlbs3yac-libgit2-0.27.3
```
