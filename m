From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glog: 0.3.4 -> 0.3.5
Date: Sun, 12 Nov 2017 17:30:37 +0000
Message-ID: <31559.r75965545@nixpkgs.nixlore.dev>
In-Reply-To: <31559@nixpkgs.nixlore.dev>
References: <31559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31559#pullrequestreview-75965545
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Success for system: x86_64-darwin

```
 /nix/store/pvzj2adpzvhv48qhs3jsgdcp1by14cg4-coreutils-8.28/bin/install -c -m 644 src/glog/logging.h src/glog/raw_logging.h src/glog/vlog_is_on.h src/glog/stl_logging.h '/nix/store/mqa0nfbkrzfbdg9a39haqc3vbamws58s-glog-0.3.5/include/glog'
 /nix/store/pvzj2adpzvhv48qhs3jsgdcp1by14cg4-coreutils-8.28/bin/mkdir -p '/nix/store/mqa0nfbkrzfbdg9a39haqc3vbamws58s-glog-0.3.5/lib/pkgconfig'
 /nix/store/pvzj2adpzvhv48qhs3jsgdcp1by14cg4-coreutils-8.28/bin/install -c -m 644 libglog.pc '/nix/store/mqa0nfbkrzfbdg9a39haqc3vbamws58s-glog-0.3.5/lib/pkgconfig'
make[1]: Leaving directory '/private/tmp/nix-build-glog-0.3.5.drv-0/source'
post-installation fixup
stripping (with flags -S) in /nix/store/mqa0nfbkrzfbdg9a39haqc3vbamws58s-glog-0.3.5/lib
patching script interpreter paths in /nix/store/mqa0nfbkrzfbdg9a39haqc3vbamws58s-glog-0.3.5
copying 1 paths...
copying path '/nix/store/mqa0nfbkrzfbdg9a39haqc3vbamws58s-glog-0.3.5'...
/nix/store/mqa0nfbkrzfbdg9a39haqc3vbamws58s-glog-0.3.5
```

Reviewed-by: GrahamcOfBorg <GrahamcOfBorg@users.noreply.github.com>
