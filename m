From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethtool: 4.17 -> 4.18
Date: Fri, 31 Aug 2018 06:51:09 +0000
Message-ID: <45833.c417569636@nixpkgs.nixlore.dev>
In-Reply-To: <45833@nixpkgs.nixlore.dev>
References: <45833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45833#issuecomment-417569636
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45833&attempt_id=9c182324-caf0-45aa-9047-8de0de77f382)

Attempted: ethtool

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ynckbsp7s2wxrmyz7vcwhg9mrmx6gcq1-ethtool-4.18
shrinking /nix/store/ynckbsp7s2wxrmyz7vcwhg9mrmx6gcq1-ethtool-4.18/sbin/ethtool
gzipping man pages under /nix/store/ynckbsp7s2wxrmyz7vcwhg9mrmx6gcq1-ethtool-4.18/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ynckbsp7s2wxrmyz7vcwhg9mrmx6gcq1-ethtool-4.18/sbin
patching script interpreter paths in /nix/store/ynckbsp7s2wxrmyz7vcwhg9mrmx6gcq1-ethtool-4.18
checking for references to /build in /nix/store/ynckbsp7s2wxrmyz7vcwhg9mrmx6gcq1-ethtool-4.18...
moving /nix/store/ynckbsp7s2wxrmyz7vcwhg9mrmx6gcq1-ethtool-4.18/sbin/* to /nix/store/ynckbsp7s2wxrmyz7vcwhg9mrmx6gcq1-ethtool-4.18/bin
/nix/store/ynckbsp7s2wxrmyz7vcwhg9mrmx6gcq1-ethtool-4.18
```
