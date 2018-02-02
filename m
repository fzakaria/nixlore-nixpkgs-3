From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttwatch: 2017-12-31 -> 2018-02-01
Date: Fri, 02 Feb 2018 08:51:16 +0000
Message-ID: <34509.c362524102@nixpkgs.nixlore.dev>
In-Reply-To: <34509@nixpkgs.nixlore.dev>
References: <34509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34509#issuecomment-362524102
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34509&attempt_id=5b1a846c-034a-4f26-ab27-f998968447f0)

Partial log (click to expand)
```
shrinking /nix/store/37mxid0vsmjmff2glhhk6v8rzx2059ds-ttwatch-2018-02-01/bin/ttbincnv
shrinking /nix/store/37mxid0vsmjmff2glhhk6v8rzx2059ds-ttwatch-2018-02-01/bin/ttwatch
shrinking /nix/store/37mxid0vsmjmff2glhhk6v8rzx2059ds-ttwatch-2018-02-01/bin/ttwatchd
shrinking /nix/store/37mxid0vsmjmff2glhhk6v8rzx2059ds-ttwatch-2018-02-01/bin/ttbinmod
strip is /nix/store/mdyy001q67hiks0g24ra53z7ckm4jfr4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/37mxid0vsmjmff2glhhk6v8rzx2059ds-ttwatch-2018-02-01/bin 
patching script interpreter paths in /nix/store/37mxid0vsmjmff2glhhk6v8rzx2059ds-ttwatch-2018-02-01
/nix/store/37mxid0vsmjmff2glhhk6v8rzx2059ds-ttwatch-2018-02-01/bin/ttbin2mysports: interpreter directive changed from "/bin/sh" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-ttwatch-2018-02-01.drv-0 in /nix/store/37mxid0vsmjmff2glhhk6v8rzx2059ds-ttwatch-2018-02-01...
/nix/store/37mxid0vsmjmff2glhhk6v8rzx2059ds-ttwatch-2018-02-01
```
