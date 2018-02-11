From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Dlang update
Date: Sun, 11 Feb 2018 01:26:30 +0000
Message-ID: <34812.c364710914@nixpkgs.nixlore.dev>
In-Reply-To: <34812@nixpkgs.nixlore.dev>
References: <34812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34812#issuecomment-364710914
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did the update and now nix-build is stopping right at the beginning. :-/

> nix-build -A dmd
these derivations will be built:
  /nix/store/5h0d608gm0fn83jjcxdgvsaj9prcrnbb-dmd.drv
  /nix/store/vvy5r7j489my262f7qb3yy55319sg2lb-druntime.drv
  /nix/store/8yjsssadxk7wdb90pwjxqg7hi4095i5s-dmdBuild-2.078.2.drv
  /nix/store/9shv1rc5nc9jsly7msc73dh2arnxjljp-phobosUnittests-2.078.2.drv
  /nix/store/h4ga1vfh2j2fnvpibplhzhl9c3p8bzxi-dmd-2.078.2.drv
these paths will be fetched (128.47 MiB download, 609.35 MiB unpacked):
  /nix/store/24i0p29d4cw0vissa7wvmg16vb66jnsl-apple-lib-xpc
  /nix/store/26ssd6a59dw9lcsh5ycfp7m0jdby2sqb-apple-framework-CoreGraphics
  /nix/store/2fai9mvfi9nak6jxmqnvv9xqlq0qlinb-clang-wrapper-4.0.1
  /nix/store/cryxdda7a4pymfmn9zjkllqbc1cj58qs-dmd-2.067.1
  /nix/store/g8ljrl1hzd90ad58m1vzllxi90rpwgxd-apple-framework-IOSurface
  /nix/store/gk21pv5a8wwrj6frd5m283qjdvd1yvkn-clang-4.0.1
  /nix/store/jk9p05hmny8hlm7ryf6gqb8vv259vn76-llvm-4.0.1
  /nix/store/llppkqdpx0yvgkz38ynm5rkqnzl72zda-apple-framework-ApplicationServices
  /nix/store/np2zl9hr0p0xhhr65ijgjkf2qcskg2vf-dmdBuild-2.067.1
  /nix/store/pa9mggxfc2965vqf15nwjk58x687m0jl-stdenv-darwin
  /nix/store/qpr8ya4qjl1mbnpxrhyzanz6pgvy8yg6-MacOS_SDK-10.10
  /nix/store/z3xwixy8mqlmfxrln3i586wx89lny1is-apple-framework-Foundation
  /nix/store/z5l24i1ph8amj68ypmizl4l639vxb83x-apple-framework-ImageIO
  /nix/store/zmsg0kbyl492za3rcs6g5hjxajw403ly-apple-framework-CoreText
fetching path ‘/nix/store/jk9p05hmny8hlm7ryf6gqb8vv259vn76-llvm-4.0.1’...
building path(s) ‘/nix/store/2ml635qwfk2vfr64b6g7rc0hq5kdnjvz-dmd’
killing process 470
error: cannot kill processes for uid ‘30001’: failed due to signal 9 (Killed: 9)
