From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qpdfview: port to qt5
Date: Wed, 28 Mar 2018 11:09:59 +0000
Message-ID: <37986.c376849294@nixpkgs.nixlore.dev>
In-Reply-To: <37986@nixpkgs.nixlore.dev>
References: <37986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37986#issuecomment-376849294
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37986&attempt_id=5767a834-0ef7-4c0b-840d-1bd182ea73e0)

Attempted: qpdfview

Partial log (click to expand)
```
make[1]: Entering directory '/tmp/nix-build-qpdfview-0.4.16.drv-0/qpdfview-0.4.16'
mkdir:
cannot create directory '/1rz4g4znpzjwh1xymhjpm42vipw92pr73vdgl6xs1hycac8kf2n9'
: Permission denied

make[1]: *** [Makefile.pdf-plugin:438: install_target] Error 1
make[1]: Leaving directory '/tmp/nix-build-qpdfview-0.4.16.drv-0/qpdfview-0.4.16'
make: *** [Makefile:62: sub-pdf-plugin-pro-install_subtargets-ordered] Error 2
builder for ‘/nix/store/sn6srv73pncl8wspp7qx20px7smkn14f-qpdfview-0.4.16.drv’ failed with exit code 2
error: build of ‘/nix/store/sn6srv73pncl8wspp7qx20px7smkn14f-qpdfview-0.4.16.drv’ failed
```
