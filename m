From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: 0.29.0 -> 1.0.0
Date: Fri, 11 Oct 2019 13:20:59 +0000
Message-ID: <69252.c541061893@nixpkgs.nixlore.dev>
In-Reply-To: <69252@nixpkgs.nixlore.dev>
References: <69252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69252#issuecomment-541061893
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
ERROR: /private/var/tmp/_bazel_nixbld1/56203a21b662facfb0adf82c2b07e3a9/external/com_google_protobuf/BUILD:388:1: C++ compilation of rule '@com_google_protobuf//:protoc' failed (Exit 1) cc_wrapper.sh failed: error executing command
  (cd /private/var/tmp/_bazel_nixbld1/56203a21b662facfb0adf82c2b07e3a9/sandbox/processwrapper-sandbox/2/execroot/our_workspace && \
  exec env - \
    PATH=/nix/store/z298gvhxk2z8l0asyn1dxhbfgkyqbdzw-clang-wrapper-7.1.0/bin:/nix/store/2vz5l1vh943013fi6y4c8vrnls30s5gb-clang-7.1.0/bin:/nix/store/ywh9sd47gs8m6r2gdlrg3240zc8lzqlz-coreutils-8.31/bin:/nix/store/fppvpyp7f1018ca9bsxanmxlm0jha3z3-cctools-binutils-darwin-wrapper/bin:/nix/store/8wja3apgzfxb6sq9zlgcwbayzqbv81rg-cctools-binutils-darwin/bin:/nix/store/ywh9sd47gs8m6r2gdlrg3240zc8lzqlz-coreutils-8.31/bin:/nix/store/611gq7s9s11w5ri95fbq2adi9ifrhkmn-python3-3.7.4/bin:/nix/store/z0ql8nlhvxsw4lwlhrinbg1vf8p064w7-zulu1.8.0_121-8.20.0.5/bin:/nix/store/ywh9sd47gs8m6r2gdlrg3240zc8lzqlz-coreutils-8.31/bin:/nix/store/2vi5scm77xixrgp6jp5j2xyg02zqhr1h-findutils-4.7.0/bin:/nix/store/5hzif2m3rjyhpbnrk3g63hr1h3s73q6p-diffutils-3.7/bin:/nix/store/46j1f9xrkxb4z7bjcqgs6aq073rc3jdl-gnused-4.7/bin:/nix/store/zl63kky2pi5vd4x53g2r0nqgirs43msk-gnugrep-3.3/bin:/nix/store/2v37kq4hkyl8bvl9gvrl3ag3d22dzwfc-gawk-5.0.1/bin:/nix/store/nd7wmp6bw5w3pc5p1yfrf9g2m6bwajia-gnutar-1.32/bin:/nix/store/cy599ifm4dwdxfm1kjghd16ni4nmy81c-gzip-1.10/bin:/nix/store/riygq975bghqqlhpqp4hihlvxrbqfzqk-bzip2-1.0.6.0.1-bin/bin:/nix/store/givd6m0izs21yc8drxsy9ps7qyivjsqg-gnumake-4.2.1/bin:/nix/store/v1sp0shp912cwz3h92rmpvpbsyshiq48-bash-4.4-p23/bin:/nix/store/3v46lnv5h6ah03i0mzqhqna5d550w6ic-patch-2.7.6/bin:/nix/store/czgx3s4y2ivcf5mc3iz8jmh9p2fql9vh-xz-5.2.4-bin/bin:/nix/store/v1sp0shp912cwz3h92rmpvpbsyshiq48-bash-4.4-p23/bin:/nix/store/ywh9sd47gs8m6r2gdlrg3240zc8lzqlz-coreutils-8.31/bin:/nix/store/2vi5scm77xixrgp6jp5j2xyg02zqhr1h-findutils-4.7.0/bin:/nix/store/2v37kq4hkyl8bvl9gvrl3ag3d22dzwfc-gawk-5.0.1/bin:/nix/store/zl63kky2pi5vd4x53g2r0nqgirs43msk-gnugrep-3.3/bin:/nix/store/1dxzl7kfpr1xpiislljmxypcl7il89rf-gnutar-1.32/bin:/nix/store/46j1f9xrkxb4z7bjcqgs6aq073rc3jdl-gnused-4.7/bin:/nix/store/cy599ifm4dwdxfm1kjghd16ni4nmy81c-gzip-1.10/bin:/nix/store/9safg84mmd3cd6i0lamd7dppvxrmz3i5-which-2.21/bin:/nix/store/h9dqx3wyaicslf9cdycya16dgmrgqn96-unzip-6.0/bin \
    PWD=/proc/self/cwd \
  external/local_config_cc/cc_wrapper.sh -U_FORTIFY_SOURCE -fstack-protector -Wall -Wunused-but-set-parameter -Wno-free-nonheap-object -fno-omit-frame-pointer -g0 -O2 '-D_FORTIFY_SOURCE=1' -DNDEBUG -ffunction-sections -fdata-sections '-std=c++0x' -MD -MF bazel-out/host/bin/external/com_google_protobuf/_objs/protoc/main.d '-frandom-seed=bazel-out/host/bin/external/com_google_protobuf/_objs/protoc/main.o' -iquote external/com_google_protobuf -iquote bazel-out/host/bin/external/com_google_protobuf -iquote external/net_zlib -iquote bazel-out/host/bin/external/net_zlib -iquote external/bazel_tools -iquote bazel-out/host/bin/external/bazel_tools -isystem external/com_google_protobuf/src -isystem bazel-out/host/bin/external/com_google_protobuf/src -isystem external/net_zlib/zlib/include -isystem bazel-out/host/bin/external/net_zlib/zlib/include -g0 -g0 -fno-canonical-system-headers -Wno-builtin-macro-redefined '-D__DATE__="redacted"' '-D__TIMESTAMP__="redacted"' '-D__TIME__="redacted"' -c external/com_google_protobuf/src/google/protobuf/compiler/main.cc -o bazel-out/host/bin/external/com_google_protobuf/_objs/protoc/main.o)
Execution platform: @local_config_platform//:host
Use --sandbox_debug to see verbose messages from the sandbox
src/main/tools/process-wrapper-legacy.cc:58: "execvp(external/local_config_cc/cc_wrapper.sh, ...)": No such file or directory
INFO: Elapsed time: 5,092s, Critical Path: 0,14s
INFO: 1 process: 1 processwrapper-sandbox.
FAILED: Build did NOT complete successfully
FAILED: Build did NOT complete successfully
```

cc @kalbasit @uri-canva
