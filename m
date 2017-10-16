From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Build Tensorflow from source
Date: Mon, 16 Oct 2017 09:25:49 +0000
Message-ID: <30434.c336830943@nixpkgs.nixlore.dev>
In-Reply-To: <30434@nixpkgs.nixlore.dev>
References: <30434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30434#issuecomment-336830943
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar I'm using multi-user nix. 

Here is the output of ldd:

```
$ ldd
/tmp/nix-build-python3.6-tensorflow-1.3.1.drv-0/tensorflow-v1.3.1-src/output/execroot/tensorflow-v1.3.1-src/bazel-out/host/bin/external/protobuf/js_embed
linux-vdso.so.1 (0x00007ffe39da2000)
libstdc++.so.6 => /lib64/libstdc++.so.6 (0x00007ff8f174b000)
libgcc_s.so.1 => /lib64/libgcc_s.so.1 (0x00007ff8f1534000)
libc.so.6 => /lib64/libc.so.6 (0x00007ff8f116e000)
libm.so.6 => /lib64/libm.so.6 (0x00007ff8f0e65000)
/nix/store/yydnhs7migvlbl48wpsxan1yvq2icbr9-glibc-2.25-49/lib/ld-linux-x86-64.so.2
=> /lib64/ld-linux-x86-64.so.2 (0x0000560e970ae000)
```
