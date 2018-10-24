From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urh: add support for airspy and limesdr
Date: Wed, 24 Oct 2018 20:02:02 +0000
Message-ID: <49076.c432807591@nixpkgs.nixlore.dev>
In-Reply-To: <49076@nixpkgs.nixlore.dev>
References: <49076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49076#issuecomment-432807591
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49076&attempt_id=c73febd0-9ebc-4ae5-b617-ed9c4762e250)

Attempted: urh

Partial log (click to expand)
```
shrinking /nix/store/07dwp4b7iprwx7mv645viwfwi3ydhvga-urh-2.4.0/lib/python3.6/site-packages/urh/cythonext/auto_interpretation.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/07dwp4b7iprwx7mv645viwfwi3ydhvga-urh-2.4.0/lib/python3.6/site-packages/urh/cythonext/util.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/07dwp4b7iprwx7mv645viwfwi3ydhvga-urh-2.4.0/lib  /nix/store/07dwp4b7iprwx7mv645viwfwi3ydhvga-urh-2.4.0/bin
patching script interpreter paths in /nix/store/07dwp4b7iprwx7mv645viwfwi3ydhvga-urh-2.4.0
checking for references to /build in /nix/store/07dwp4b7iprwx7mv645viwfwi3ydhvga-urh-2.4.0...
wrapping `/nix/store/07dwp4b7iprwx7mv645viwfwi3ydhvga-urh-2.4.0/bin/urh'...
wrapping `/nix/store/07dwp4b7iprwx7mv645viwfwi3ydhvga-urh-2.4.0/bin/urh_cli'...
postPatchMkspecs
/nix/store/07dwp4b7iprwx7mv645viwfwi3ydhvga-urh-2.4.0
```
