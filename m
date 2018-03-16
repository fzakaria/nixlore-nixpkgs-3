From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] SELinux libs and tools: 2.4 -> 2.7
Date: Fri, 16 Mar 2018 21:59:12 +0000
Message-ID: <36978.c373856303@nixpkgs.nixlore.dev>
In-Reply-To: <36978@nixpkgs.nixlore.dev>
References: <36978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36978#issuecomment-373856303
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36978&attempt_id=a79df0a0-2efd-4b94-a07d-8e6b527b61f3)

Attempted: libsepol, libselinux, libsemanage, policycoreutils, checkpolicy

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/7749nh3bly19q38srw4yjv43wi2fw2am-policycoreutils-2.7/libexec  /nix/store/7749nh3bly19q38srw4yjv43wi2fw2am-policycoreutils-2.7/bin  /nix/store/7749nh3bly19q38srw4yjv43wi2fw2am-policycoreutils-2.7/sbin
patching script interpreter paths in /nix/store/7749nh3bly19q38srw4yjv43wi2fw2am-policycoreutils-2.7
/nix/store/7749nh3bly19q38srw4yjv43wi2fw2am-policycoreutils-2.7/sbin/fixfiles: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/7749nh3bly19q38srw4yjv43wi2fw2am-policycoreutils-2.7...
moving /nix/store/7749nh3bly19q38srw4yjv43wi2fw2am-policycoreutils-2.7/sbin/* to /nix/store/7749nh3bly19q38srw4yjv43wi2fw2am-policycoreutils-2.7/bin
/nix/store/xvhmxmkx2jmis72nywgn5ha5qp20b8ba-libsepol-2.7
/nix/store/xrs3h0d8iby18mk0vr1wiiqmkrxnc9r3-libselinux-2.7
/nix/store/1prjv8gm5pydr2cpnhskq6738kccxnim-libsemanage-2.7
/nix/store/7749nh3bly19q38srw4yjv43wi2fw2am-policycoreutils-2.7
/nix/store/73ms89sm8kl67jf5fc5icrknmdby1n9r-checkpolicy-2.7
```
