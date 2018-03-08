From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goaccess: 1.1.1 -> 1.2
Date: Thu, 08 Mar 2018 20:26:40 +0000
Message-ID: <36561.c371613517@nixpkgs.nixlore.dev>
In-Reply-To: <36561@nixpkgs.nixlore.dev>
References: <36561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36561#issuecomment-371613517
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36561&attempt_id=b21925f3-edb8-46ae-a67a-840c3e7902a1)

Partial log (click to expand)
```
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 644 goaccess.1 '/nix/store/lpnpmvs004wxl2pyx67m8qi64rlcwsvp-goaccess-1.2/share/man/man1'
make[2]: Leaving directory '/private/tmp/nix-build-goaccess-1.2.drv-0/goaccess-1.2'
make[1]: Leaving directory '/private/tmp/nix-build-goaccess-1.2.drv-0/goaccess-1.2'
glibPreFixupPhase
post-installation fixup
gzipping man pages under /nix/store/lpnpmvs004wxl2pyx67m8qi64rlcwsvp-goaccess-1.2/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/lpnpmvs004wxl2pyx67m8qi64rlcwsvp-goaccess-1.2/bin
patching script interpreter paths in /nix/store/lpnpmvs004wxl2pyx67m8qi64rlcwsvp-goaccess-1.2
/nix/store/lpnpmvs004wxl2pyx67m8qi64rlcwsvp-goaccess-1.2
```
