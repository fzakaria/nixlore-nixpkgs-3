From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass: 1.6.7 -> 1.6.11
Date: Wed, 28 Feb 2018 00:33:34 +0000
Message-ID: <35845.c369077841@nixpkgs.nixlore.dev>
In-Reply-To: <35845@nixpkgs.nixlore.dev>
References: <35845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35845#issuecomment-369077841
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35845&attempt_id=ad333e49-58c3-4137-a9ef-244215b1d363)

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/71h4kzxksjj9vzfbcrdv7364fy3yxzfm-gopass-1.6.11-bin
checking for references to /build in /nix/store/71h4kzxksjj9vzfbcrdv7364fy3yxzfm-gopass-1.6.11-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/aqzjbacd2igs86wppdwa0nvy9hc1h33h-gopass-1.6.11
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/aqzjbacd2igs86wppdwa0nvy9hc1h33h-gopass-1.6.11
/nix/store/aqzjbacd2igs86wppdwa0nvy9hc1h33h-gopass-1.6.11/share/go/src/github.com/justwatchcom/gopass/vendor/github.com/gdamore/tcell/terminfo/mkdatabase.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xb5jmm0qvf472sa1v2s4aqakfr7lrw33-bash-4.4-p12/bin/bash"
/nix/store/aqzjbacd2igs86wppdwa0nvy9hc1h33h-gopass-1.6.11/share/go/src/github.com/justwatchcom/gopass/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xb5jmm0qvf472sa1v2s4aqakfr7lrw33-bash-4.4-p12/bin/bash"
/nix/store/aqzjbacd2igs86wppdwa0nvy9hc1h33h-gopass-1.6.11/share/go/src/github.com/justwatchcom/gopass/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xb5jmm0qvf472sa1v2s4aqakfr7lrw33-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/aqzjbacd2igs86wppdwa0nvy9hc1h33h-gopass-1.6.11...
/nix/store/71h4kzxksjj9vzfbcrdv7364fy3yxzfm-gopass-1.6.11-bin
```
