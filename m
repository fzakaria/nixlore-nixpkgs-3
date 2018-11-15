From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.ClusterSSH: init at 4.13.2
Date: Thu, 15 Nov 2018 19:36:48 +0000
Message-ID: <48857.c439163827@nixpkgs.nixlore.dev>
In-Reply-To: <48857@nixpkgs.nixlore.dev>
References: <48857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48857#issuecomment-439163827
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48857&attempt_id=fc8215dd-de6b-44d2-a647-ef4dc8474c04)

Attempted: perlPackages.ClusterSSH

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/58lissxzppdn2cy62abhfq98ln83lvqd-perl5.28.0-App-ClusterSSH-4.13.2/lib  /nix/store/58lissxzppdn2cy62abhfq98ln83lvqd-perl5.28.0-App-ClusterSSH-4.13.2/bin
patching script interpreter paths in /nix/store/58lissxzppdn2cy62abhfq98ln83lvqd-perl5.28.0-App-ClusterSSH-4.13.2
checking for references to /build in /nix/store/58lissxzppdn2cy62abhfq98ln83lvqd-perl5.28.0-App-ClusterSSH-4.13.2...
shrinking RPATHs of ELF executables and libraries in /nix/store/8308zlb51l4i74xjmdh2k2l4gfqn46i7-perl5.28.0-App-ClusterSSH-4.13.2-devdoc
gzipping man pages under /nix/store/8308zlb51l4i74xjmdh2k2l4gfqn46i7-perl5.28.0-App-ClusterSSH-4.13.2-devdoc/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/8308zlb51l4i74xjmdh2k2l4gfqn46i7-perl5.28.0-App-ClusterSSH-4.13.2-devdoc
checking for references to /build in /nix/store/8308zlb51l4i74xjmdh2k2l4gfqn46i7-perl5.28.0-App-ClusterSSH-4.13.2-devdoc...
/nix/store/58lissxzppdn2cy62abhfq98ln83lvqd-perl5.28.0-App-ClusterSSH-4.13.2
```
