From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.NetSCP & perlPackages.NetSSH: init at 0.08 & 0.09
Date: Thu, 20 Sep 2018 15:05:33 +0000
Message-ID: <46896.c423218267@nixpkgs.nixlore.dev>
In-Reply-To: <46896@nixpkgs.nixlore.dev>
References: <46896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46896#issuecomment-423218267
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46896&attempt_id=4243f083-4403-4546-8920-934fca791d19)

Attempted: perlPackages.NetSCP, perlPackages.NetSSH

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/qhdzqdy8an1y8xybz3jl49qla2p6687f-perl5.28.0-Net-SCP-0.08.reprise/lib
patching script interpreter paths in /nix/store/qhdzqdy8an1y8xybz3jl49qla2p6687f-perl5.28.0-Net-SCP-0.08.reprise
checking for references to /build in /nix/store/qhdzqdy8an1y8xybz3jl49qla2p6687f-perl5.28.0-Net-SCP-0.08.reprise...
shrinking RPATHs of ELF executables and libraries in /nix/store/jqylai4gg3aj11fpsmz9cbrg3l262ss4-perl5.28.0-Net-SCP-0.08.reprise-devdoc
gzipping man pages under /nix/store/jqylai4gg3aj11fpsmz9cbrg3l262ss4-perl5.28.0-Net-SCP-0.08.reprise-devdoc/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/jqylai4gg3aj11fpsmz9cbrg3l262ss4-perl5.28.0-Net-SCP-0.08.reprise-devdoc
checking for references to /build in /nix/store/jqylai4gg3aj11fpsmz9cbrg3l262ss4-perl5.28.0-Net-SCP-0.08.reprise-devdoc...
/nix/store/qhdzqdy8an1y8xybz3jl49qla2p6687f-perl5.28.0-Net-SCP-0.08.reprise
/nix/store/a0g600bd6sfaxm60f1wagimgdaay0cmr-perl5.28.0-Net-SSH-0.09
```
