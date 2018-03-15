From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] SELinux libs and tools: 2.4 -> 2.7
Date: Thu, 15 Mar 2018 09:26:17 +0000
Message-ID: <36978.c373312745@nixpkgs.nixlore.dev>
In-Reply-To: <36978@nixpkgs.nixlore.dev>
References: <36978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36978#issuecomment-373312745
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36978&attempt_id=3e5cb003-822e-4b57-82a7-2cee60bcbfae)

Attempted: libselinux, libsemanage, policycoreutils, checkpolicy

The following builds were skipped because they don't evaluate on aarch64-linux: libsepool

Partial log (click to expand)
```
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hq0m5kfq923299n3k6sh8mjm63b5aq56-policycoreutils-2.7/libexec  /nix/store/hq0m5kfq923299n3k6sh8mjm63b5aq56-policycoreutils-2.7/bin  /nix/store/hq0m5kfq923299n3k6sh8mjm63b5aq56-policycoreutils-2.7/sbin
patching script interpreter paths in /nix/store/hq0m5kfq923299n3k6sh8mjm63b5aq56-policycoreutils-2.7
/nix/store/hq0m5kfq923299n3k6sh8mjm63b5aq56-policycoreutils-2.7/sbin/fixfiles: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/hq0m5kfq923299n3k6sh8mjm63b5aq56-policycoreutils-2.7...
moving /nix/store/hq0m5kfq923299n3k6sh8mjm63b5aq56-policycoreutils-2.7/sbin/* to /nix/store/hq0m5kfq923299n3k6sh8mjm63b5aq56-policycoreutils-2.7/bin
/nix/store/k39qmghs50z7igga6bcplx2jqy8syjfx-libselinux-2.7
/nix/store/0sr2ywbc4j62z2yfsagj6f20fn8zpd88-libsemanage-2.7
/nix/store/hq0m5kfq923299n3k6sh8mjm63b5aq56-policycoreutils-2.7
/nix/store/mh6gcyvsamz0icnbnkq3144mlsip4v31-checkpolicy-2.7
```
