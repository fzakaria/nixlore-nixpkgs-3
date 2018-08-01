From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldmtool: init at 0.2.4
Date: Wed, 01 Aug 2018 09:37:40 +0000
Message-ID: <43975.c409515574@nixpkgs.nixlore.dev>
In-Reply-To: <43975@nixpkgs.nixlore.dev>
References: <43975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43975#issuecomment-409515574
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43975&attempt_id=d1ca63ae-5b37-4d68-a49b-f2b4ca961730)

Attempted: ldmtool

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8iysnnq8hxvln47x6lszs4q4dyk5hbsv-ldmtool-0.2.4
shrinking /nix/store/8iysnnq8hxvln47x6lszs4q4dyk5hbsv-ldmtool-0.2.4/bin/ldmtool
shrinking /nix/store/8iysnnq8hxvln47x6lszs4q4dyk5hbsv-ldmtool-0.2.4/lib/libldm-1.0.so.0.0.0
gzipping man pages under /nix/store/8iysnnq8hxvln47x6lszs4q4dyk5hbsv-ldmtool-0.2.4/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8iysnnq8hxvln47x6lszs4q4dyk5hbsv-ldmtool-0.2.4/lib  /nix/store/8iysnnq8hxvln47x6lszs4q4dyk5hbsv-ldmtool-0.2.4/bin
patching script interpreter paths in /nix/store/8iysnnq8hxvln47x6lszs4q4dyk5hbsv-ldmtool-0.2.4
checking for references to /build in /nix/store/8iysnnq8hxvln47x6lszs4q4dyk5hbsv-ldmtool-0.2.4...
/nix/store/8iysnnq8hxvln47x6lszs4q4dyk5hbsv-ldmtool-0.2.4
```
