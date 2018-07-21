From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dejagnu: 1.6 -> 1.6.1
Date: Sat, 21 Jul 2018 08:50:45 +0000
Message-ID: <43876.c406781707@nixpkgs.nixlore.dev>
In-Reply-To: <43876@nixpkgs.nixlore.dev>
References: <43876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43876#issuecomment-406781707
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43876&attempt_id=a59c7618-ccc9-4d78-917a-619e4dee35e3)

Attempted: dejagnu

Partial log (click to expand)
```
 /nix/store/4biv886kklq2jbx8ca23krwn66kcp53a-coreutils-8.29/bin/install -c -m 644 stub-loader.c testglue.c runtest.exp lib/debugger.exp lib/dejagnu.exp lib/dg.exp lib/dmucs.exp lib/framework.exp lib/ftp.exp lib/kermit.exp lib/libgloss.exp lib/remote.exp lib/rlogin.exp lib/rsh.exp lib/ssh.exp lib/standard.exp lib/target.exp lib/targetdb.exp lib/telnet.exp lib/tip.exp lib/utils.exp '/nix/store/a4knw3snna812b6dscbjl8w8fj4j4zpc-dejagnu-1.6.1/share/dejagnu'
make[1]: Leaving directory '/private/tmp/nix-build-dejagnu-1.6.1.drv-0/dejagnu-1.6.1'
post-installation fixup
gzipping man pages under /nix/store/a4knw3snna812b6dscbjl8w8fj4j4zpc-dejagnu-1.6.1/share/man/
strip is /nix/store/8axizw5mf6dx7wip65nbkyrmlkhmjhc5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/a4knw3snna812b6dscbjl8w8fj4j4zpc-dejagnu-1.6.1/bin
patching script interpreter paths in /nix/store/a4knw3snna812b6dscbjl8w8fj4j4zpc-dejagnu-1.6.1
/nix/store/a4knw3snna812b6dscbjl8w8fj4j4zpc-dejagnu-1.6.1/bin/.runtest-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/mdzgfbangzw62b6cb48dg0q83sxdy12y-bash-4.4-p23/bin/sh"
/nix/store/a4knw3snna812b6dscbjl8w8fj4j4zpc-dejagnu-1.6.1/share/dejagnu/libexec/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/mdzgfbangzw62b6cb48dg0q83sxdy12y-bash-4.4-p23/bin/sh"
/nix/store/a4knw3snna812b6dscbjl8w8fj4j4zpc-dejagnu-1.6.1
```
