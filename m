From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvramtool: init at 4.8.1
Date: Mon, 17 Sep 2018 13:20:22 +0000
Message-ID: <46774.c422012908@nixpkgs.nixlore.dev>
In-Reply-To: <46774@nixpkgs.nixlore.dev>
References: <46774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46774#issuecomment-422012908
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46774&attempt_id=7f006726-1ed8-4336-918e-ca78471c5182)

Attempted: nvramtool

Partial log (click to expand)
```
make: Leaving directory '/build/coreboot/util/nvramtool'
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gw35iwydkih2d50in8k9h8wramr7v6v9-nvramtool-4.8.1
shrinking /nix/store/gw35iwydkih2d50in8k9h8wramr7v6v9-nvramtool-4.8.1/bin/nvramtool
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gw35iwydkih2d50in8k9h8wramr7v6v9-nvramtool-4.8.1/bin
patching script interpreter paths in /nix/store/gw35iwydkih2d50in8k9h8wramr7v6v9-nvramtool-4.8.1
checking for references to /build in /nix/store/gw35iwydkih2d50in8k9h8wramr7v6v9-nvramtool-4.8.1...
/nix/store/gw35iwydkih2d50in8k9h8wramr7v6v9-nvramtool-4.8.1
```
