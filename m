From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.ClusterSSH: init at 4.13.2
Date: Thu, 15 Nov 2018 19:29:10 +0000
Message-ID: <48857.c439161481@nixpkgs.nixlore.dev>
In-Reply-To: <48857@nixpkgs.nixlore.dev>
References: <48857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48857#issuecomment-439161481
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48857&attempt_id=6322dd7a-95fa-45ee-a3dd-4dfeb7eb12f4)

Attempted: perlPackages.ClusterSSH

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xsn0s5g49650y89241vdal28wz1l7knk-perl5.28.0-App-ClusterSSH-4.13.2/lib  /nix/store/xsn0s5g49650y89241vdal28wz1l7knk-perl5.28.0-App-ClusterSSH-4.13.2/bin
patching script interpreter paths in /nix/store/xsn0s5g49650y89241vdal28wz1l7knk-perl5.28.0-App-ClusterSSH-4.13.2
checking for references to /build in /nix/store/xsn0s5g49650y89241vdal28wz1l7knk-perl5.28.0-App-ClusterSSH-4.13.2...
shrinking RPATHs of ELF executables and libraries in /nix/store/gzynavpxaw0d87w3qk0yg23ddk26h39b-perl5.28.0-App-ClusterSSH-4.13.2-devdoc
gzipping man pages under /nix/store/gzynavpxaw0d87w3qk0yg23ddk26h39b-perl5.28.0-App-ClusterSSH-4.13.2-devdoc/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/gzynavpxaw0d87w3qk0yg23ddk26h39b-perl5.28.0-App-ClusterSSH-4.13.2-devdoc
checking for references to /build in /nix/store/gzynavpxaw0d87w3qk0yg23ddk26h39b-perl5.28.0-App-ClusterSSH-4.13.2-devdoc...
/nix/store/xsn0s5g49650y89241vdal28wz1l7knk-perl5.28.0-App-ClusterSSH-4.13.2
```
