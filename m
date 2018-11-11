From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetds: enable odbcSupport by default
Date: Sun, 11 Nov 2018 01:01:34 +0000
Message-ID: <49975.c437634618@nixpkgs.nixlore.dev>
In-Reply-To: <49975@nixpkgs.nixlore.dev>
References: <49975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49975#issuecomment-437634618
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49975&attempt_id=510339b9-523b-4d0c-9b17-7633d31ffb96)

Attempted: freetds

Partial log (click to expand)
```
shrinking /nix/store/6019527dwzihchggvw83bxqdayqp9h9j-freetds-1.00.94/lib/libtdsodbc.so.0.0.0
shrinking /nix/store/6019527dwzihchggvw83bxqdayqp9h9j-freetds-1.00.94/lib/libsybdb.so.5.1.0
shrinking /nix/store/6019527dwzihchggvw83bxqdayqp9h9j-freetds-1.00.94/lib/libct.so.4.0.0
gzipping man pages under /nix/store/6019527dwzihchggvw83bxqdayqp9h9j-freetds-1.00.94/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6019527dwzihchggvw83bxqdayqp9h9j-freetds-1.00.94/lib  /nix/store/6019527dwzihchggvw83bxqdayqp9h9j-freetds-1.00.94/bin
patching script interpreter paths in /nix/store/6019527dwzihchggvw83bxqdayqp9h9j-freetds-1.00.94
/nix/store/6019527dwzihchggvw83bxqdayqp9h9j-freetds-1.00.94/bin/osql: interpreter directive changed from " /bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/6019527dwzihchggvw83bxqdayqp9h9j-freetds-1.00.94...
/nix/store/6019527dwzihchggvw83bxqdayqp9h9j-freetds-1.00.94
```
