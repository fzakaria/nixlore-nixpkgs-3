From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetds: 1.00.80 -> 1.00.91
Date: Fri, 04 May 2018 15:23:07 +0000
Message-ID: <39963.c386635388@nixpkgs.nixlore.dev>
In-Reply-To: <39963@nixpkgs.nixlore.dev>
References: <39963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39963#issuecomment-386635388
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39963&attempt_id=b4dc2607-5120-4674-9b6b-98cb95d4cf22)

Attempted: freetds

Partial log (click to expand)
```
shrinking /nix/store/ilcnh3y9x9ikl7aa615j8lqwwpysn03d-freetds-1.00.91/bin/freebcp
shrinking /nix/store/ilcnh3y9x9ikl7aa615j8lqwwpysn03d-freetds-1.00.91/lib/libsybdb.so.5.1.0
shrinking /nix/store/ilcnh3y9x9ikl7aa615j8lqwwpysn03d-freetds-1.00.91/lib/libct.so.4.0.0
gzipping man pages under /nix/store/ilcnh3y9x9ikl7aa615j8lqwwpysn03d-freetds-1.00.91/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ilcnh3y9x9ikl7aa615j8lqwwpysn03d-freetds-1.00.91/lib  /nix/store/ilcnh3y9x9ikl7aa615j8lqwwpysn03d-freetds-1.00.91/bin
patching script interpreter paths in /nix/store/ilcnh3y9x9ikl7aa615j8lqwwpysn03d-freetds-1.00.91
/nix/store/ilcnh3y9x9ikl7aa615j8lqwwpysn03d-freetds-1.00.91/bin/osql: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/ilcnh3y9x9ikl7aa615j8lqwwpysn03d-freetds-1.00.91...
/nix/store/ilcnh3y9x9ikl7aa615j8lqwwpysn03d-freetds-1.00.91
```
