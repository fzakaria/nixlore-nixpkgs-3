From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: 1.2.0 -> 1.2.4
Date: Tue, 12 Jun 2018 06:23:04 +0000
Message-ID: <41875.c396478787@nixpkgs.nixlore.dev>
In-Reply-To: <41875@nixpkgs.nixlore.dev>
References: <41875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41875#issuecomment-396478787
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41875&attempt_id=5296d42c-6351-4937-b91d-ec0f76b42e3d)

Attempted: packer

Partial log (click to expand)
```
/nix/store/803gq4656rhf8igahmw35pdk5nczpbfy-packer-1.2.4/share/go/src/github.com/hashicorp/packer/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash -e"
/nix/store/803gq4656rhf8igahmw35pdk5nczpbfy-packer-1.2.4/share/go/src/github.com/hashicorp/packer/vendor/github.com/posener/complete/test.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
/nix/store/803gq4656rhf8igahmw35pdk5nczpbfy-packer-1.2.4/share/go/src/github.com/hashicorp/packer/vendor/github.com/ugorji/go/codec/prebuild.sh: interpreter directive changed from "/bin/bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
/nix/store/803gq4656rhf8igahmw35pdk5nczpbfy-packer-1.2.4/share/go/src/github.com/hashicorp/packer/vendor/github.com/ugorji/go/codec/tests.sh: interpreter directive changed from "/bin/bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
/nix/store/803gq4656rhf8igahmw35pdk5nczpbfy-packer-1.2.4/share/go/src/github.com/hashicorp/packer/vendor/github.com/ChrisTrenkamp/goxpath/coverage.sh: interpreter directive changed from "/bin/bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
/nix/store/803gq4656rhf8igahmw35pdk5nczpbfy-packer-1.2.4/share/go/src/github.com/hashicorp/packer/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
/nix/store/803gq4656rhf8igahmw35pdk5nczpbfy-packer-1.2.4/share/go/src/github.com/hashicorp/packer/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
/nix/store/803gq4656rhf8igahmw35pdk5nczpbfy-packer-1.2.4/share/go/src/github.com/hashicorp/packer/website/scripts/deploy.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/803gq4656rhf8igahmw35pdk5nczpbfy-packer-1.2.4...
/nix/store/yg4s0bcacc0wairpz268wngij4aqa5c4-packer-1.2.4-bin
```
