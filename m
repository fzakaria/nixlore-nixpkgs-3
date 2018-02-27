From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geos: 3.6.1 -> 3.6.2
Date: Tue, 27 Feb 2018 04:11:31 +0000
Message-ID: <35706.c368741379@nixpkgs.nixlore.dev>
In-Reply-To: <35706@nixpkgs.nixlore.dev>
References: <35706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35706#issuecomment-368741379
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35706&attempt_id=c585bd38-359f-401f-8953-97ca4d428248)

Partial log (click to expand)
```
make[3]: Nothing to be done for 'install-exec-am'.
make[3]: Nothing to be done for 'install-data-am'.
make[3]: Leaving directory '/private/tmp/nix-build-geos-3.6.2.drv-0/geos-3.6.2'
make[2]: Leaving directory '/private/tmp/nix-build-geos-3.6.2.drv-0/geos-3.6.2'
make[1]: Leaving directory '/private/tmp/nix-build-geos-3.6.2.drv-0/geos-3.6.2'
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/pl6pyc6v9d36qckhabj3ykna00gvdgh0-geos-3.6.2/lib  /nix/store/pl6pyc6v9d36qckhabj3ykna00gvdgh0-geos-3.6.2/bin
patching script interpreter paths in /nix/store/pl6pyc6v9d36qckhabj3ykna00gvdgh0-geos-3.6.2
/nix/store/pl6pyc6v9d36qckhabj3ykna00gvdgh0-geos-3.6.2/bin/geos-config: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
```
