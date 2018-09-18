From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] czmq: 4.0.2 -> 4.1.1
Date: Tue, 18 Sep 2018 19:57:09 +0000
Message-ID: <46855.c422529699@nixpkgs.nixlore.dev>
In-Reply-To: <46855@nixpkgs.nixlore.dev>
References: <46855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46855#issuecomment-422529699
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46855&attempt_id=9c9bcbe5-d0ea-4661-8763-921d4d612e81)

Attempted: czmq

Partial log (click to expand)
```
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/install -c -m 644 api/python_cffi.slurp api/zactor.api api/zargs.api api/zarmour.api api/zcert.api api/zcertstore.api api/zchunk.api api/zclock.api api/zconfig.api api/zdigest.api api/zdir.api api/zdir_patch.api api/zfile.api api/zframe.api api/zhash.api api/zhashx.api api/ziflist.api api/zlist.api api/zlistx.api api/zloop.api api/zmsg.api api/zpoller.api api/zproc.api api/zsock_option.api api/zsock.api api/zstr.api api/zsys.api api/ztimerset.api api/ztrie.api api/zuuid.api api/zgossip_msg.api '/nix/store/rqnf1f89lx1cmcgs7n0qgm9hv48rgxyn-czmq-4.1.1/share/zproject/czmq'
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/mkdir -p '/nix/store/rqnf1f89lx1cmcgs7n0qgm9hv48rgxyn-czmq-4.1.1/lib/pkgconfig'
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/install -c -m 644 src/libczmq.pc '/nix/store/rqnf1f89lx1cmcgs7n0qgm9hv48rgxyn-czmq-4.1.1/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-czmq-4.1.1.drv-0/czmq-4.1.1'
make[1]: Leaving directory '/private/tmp/nix-build-czmq-4.1.1.drv-0/czmq-4.1.1'
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rqnf1f89lx1cmcgs7n0qgm9hv48rgxyn-czmq-4.1.1/lib  /nix/store/rqnf1f89lx1cmcgs7n0qgm9hv48rgxyn-czmq-4.1.1/bin
patching script interpreter paths in /nix/store/rqnf1f89lx1cmcgs7n0qgm9hv48rgxyn-czmq-4.1.1
/nix/store/rqnf1f89lx1cmcgs7n0qgm9hv48rgxyn-czmq-4.1.1
```
