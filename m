From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capstone: 3.0.4 -> 3.0.5
Date: Sun, 22 Jul 2018 03:26:50 +0000
Message-ID: <43948.c406838313@nixpkgs.nixlore.dev>
In-Reply-To: <43948@nixpkgs.nixlore.dev>
References: <43948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43948#issuecomment-406838313
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43948&attempt_id=0e603832-df70-4c90-adb4-62e95d6759ac)

Attempted: capstone

Partial log (click to expand)
```
install -m0755 cstool/cstool /nix/store/5mwjnlyprpbynqc0ran727zrhqrjqcwv-capstone-3.0.5/bin
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5mwjnlyprpbynqc0ran727zrhqrjqcwv-capstone-3.0.5
shrinking /nix/store/5mwjnlyprpbynqc0ran727zrhqrjqcwv-capstone-3.0.5/bin/cstool
shrinking /nix/store/5mwjnlyprpbynqc0ran727zrhqrjqcwv-capstone-3.0.5/lib/libcapstone.so.3
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5mwjnlyprpbynqc0ran727zrhqrjqcwv-capstone-3.0.5/lib  /nix/store/5mwjnlyprpbynqc0ran727zrhqrjqcwv-capstone-3.0.5/bin
patching script interpreter paths in /nix/store/5mwjnlyprpbynqc0ran727zrhqrjqcwv-capstone-3.0.5
checking for references to /build in /nix/store/5mwjnlyprpbynqc0ran727zrhqrjqcwv-capstone-3.0.5...
/nix/store/5mwjnlyprpbynqc0ran727zrhqrjqcwv-capstone-3.0.5
```
