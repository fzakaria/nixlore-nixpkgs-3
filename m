From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] j: 806 -> 808
Date: Fri, 20 Apr 2018 11:56:14 +0000
Message-ID: <39228.c383073277@nixpkgs.nixlore.dev>
In-Reply-To: <39228@nixpkgs.nixlore.dev>
References: <39228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39228#issuecomment-383073277
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39228&attempt_id=7d9bb389-7c83-4bd0-9730-54336715b9a3)

Attempted: j

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s4j1rrnwdrrqdaiyqci4c0cqy3azlnl2-j-808
shrinking /nix/store/s4j1rrnwdrrqdaiyqci4c0cqy3azlnl2-j-808/bin/jconsole
shrinking /nix/store/s4j1rrnwdrrqdaiyqci4c0cqy3azlnl2-j-808/bin/libj.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s4j1rrnwdrrqdaiyqci4c0cqy3azlnl2-j-808/bin
patching script interpreter paths in /nix/store/s4j1rrnwdrrqdaiyqci4c0cqy3azlnl2-j-808
checking for references to /build in /nix/store/s4j1rrnwdrrqdaiyqci4c0cqy3azlnl2-j-808...
/nix/store/s4j1rrnwdrrqdaiyqci4c0cqy3azlnl2-j-808
```
