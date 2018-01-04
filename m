From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass: 1.6.6 -> 1.6.7
Date: Thu, 04 Jan 2018 08:45:17 +0000
Message-ID: <33411.r86576260@nixpkgs.nixlore.dev>
In-Reply-To: <33411@nixpkgs.nixlore.dev>
References: <33411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33411#pullrequestreview-86576260
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-darwin

```
post-installation fixup
strip is /nix/store/bhfkh37smh9lc5bngdha6zx98k6w6cgd-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ipv4a0gf1mjqi1qww6czghf32zha1c7s-gopass-1.6.7-bin/bin 
patching script interpreter paths in /nix/store/ipv4a0gf1mjqi1qww6czghf32zha1c7s-gopass-1.6.7-bin
strip is /nix/store/bhfkh37smh9lc5bngdha6zx98k6w6cgd-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/nqinkrk4fy42fgbp7ywf3zpvvny0qa3q-gopass-1.6.7
/nix/store/nqinkrk4fy42fgbp7ywf3zpvvny0qa3q-gopass-1.6.7/share/go/src/github.com/justwatchcom/gopass/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/hgsbnqhg7zr5vbjazb250ac4wnj3cfhy-bash-4.4-p12/bin/bash"
/nix/store/nqinkrk4fy42fgbp7ywf3zpvvny0qa3q-gopass-1.6.7/share/go/src/github.com/justwatchcom/gopass/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/hgsbnqhg7zr5vbjazb250ac4wnj3cfhy-bash-4.4-p12/bin/bash"
/nix/store/nqinkrk4fy42fgbp7ywf3zpvvny0qa3q-gopass-1.6.7/share/go/src/github.com/justwatchcom/gopass/vendor/github.com/gdamore/tcell/terminfo/mkdatabase.sh: interpreter directive changed from "/bin/bash" to "/nix/store/hgsbnqhg7zr5vbjazb250ac4wnj3cfhy-bash-4.4-p12/bin/bash"
/nix/store/ipv4a0gf1mjqi1qww6czghf32zha1c7s-gopass-1.6.7-bin
```
