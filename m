From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] SELinux libs and tools: 2.4 -> 2.7
Date: Thu, 15 Mar 2018 09:24:19 +0000
Message-ID: <36978.c373312165@nixpkgs.nixlore.dev>
In-Reply-To: <36978@nixpkgs.nixlore.dev>
References: <36978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36978#issuecomment-373312165
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36978&attempt_id=78410985-a7b8-4cdb-9d83-f5bb72cf595e)

Attempted: libselinux, libsemanage, policycoreutils, checkpolicy

The following builds were skipped because they don't evaluate on x86_64-linux: libsepool

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/276dvgnylyflqnv8f8gs9j4r4yvf8s5i-policycoreutils-2.7/libexec  /nix/store/276dvgnylyflqnv8f8gs9j4r4yvf8s5i-policycoreutils-2.7/bin  /nix/store/276dvgnylyflqnv8f8gs9j4r4yvf8s5i-policycoreutils-2.7/sbin
patching script interpreter paths in /nix/store/276dvgnylyflqnv8f8gs9j4r4yvf8s5i-policycoreutils-2.7
/nix/store/276dvgnylyflqnv8f8gs9j4r4yvf8s5i-policycoreutils-2.7/sbin/fixfiles: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/276dvgnylyflqnv8f8gs9j4r4yvf8s5i-policycoreutils-2.7...
moving /nix/store/276dvgnylyflqnv8f8gs9j4r4yvf8s5i-policycoreutils-2.7/sbin/* to /nix/store/276dvgnylyflqnv8f8gs9j4r4yvf8s5i-policycoreutils-2.7/bin
/nix/store/zw1m95k8rhhzn13ipz3p5b56gb4qr93w-libselinux-2.7
/nix/store/xyi7sq79bkpx6wwqqbgjp3l3rasd3c7q-libsemanage-2.7
/nix/store/276dvgnylyflqnv8f8gs9j4r4yvf8s5i-policycoreutils-2.7
/nix/store/xzifskgagi70z9cw77z9cib1mfd59vv0-checkpolicy-2.7
```
