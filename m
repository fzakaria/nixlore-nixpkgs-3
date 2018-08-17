From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetds: 1.00.91 -> 1.00.94
Date: Fri, 17 Aug 2018 10:30:09 +0000
Message-ID: <45234.c413825153@nixpkgs.nixlore.dev>
In-Reply-To: <45234@nixpkgs.nixlore.dev>
References: <45234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45234#issuecomment-413825153
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45234&attempt_id=e16ad563-c89c-466e-aa72-e61d173d0ca5)

Attempted: freetds

Partial log (click to expand)
```
shrinking /nix/store/15nrbm781j9xanfp80jny51bb4an8pbm-freetds-1.00.94/bin/tdspool
shrinking /nix/store/15nrbm781j9xanfp80jny51bb4an8pbm-freetds-1.00.94/lib/libsybdb.so.5.1.0
shrinking /nix/store/15nrbm781j9xanfp80jny51bb4an8pbm-freetds-1.00.94/lib/libct.so.4.0.0
gzipping man pages under /nix/store/15nrbm781j9xanfp80jny51bb4an8pbm-freetds-1.00.94/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/15nrbm781j9xanfp80jny51bb4an8pbm-freetds-1.00.94/lib  /nix/store/15nrbm781j9xanfp80jny51bb4an8pbm-freetds-1.00.94/bin
patching script interpreter paths in /nix/store/15nrbm781j9xanfp80jny51bb4an8pbm-freetds-1.00.94
/nix/store/15nrbm781j9xanfp80jny51bb4an8pbm-freetds-1.00.94/bin/osql: interpreter directive changed from " /bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/15nrbm781j9xanfp80jny51bb4an8pbm-freetds-1.00.94...
/nix/store/15nrbm781j9xanfp80jny51bb4an8pbm-freetds-1.00.94
```
