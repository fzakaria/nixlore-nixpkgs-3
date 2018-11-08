From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] varnish6: 6.1.0 -> 6.1.1
Date: Thu, 08 Nov 2018 15:34:22 +0000
Message-ID: <49908.c437038539@nixpkgs.nixlore.dev>
In-Reply-To: <49908@nixpkgs.nixlore.dev>
References: <49908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49908#issuecomment-437038539
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49908&attempt_id=5300d50e-b0f0-4dff-b9ae-a2403e771dd9)

Attempted: varnish6

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xy4fq1xijps1hfmx0ggqh5i6mjxw0nys-varnish-6.1.1-dev/lib
patching script interpreter paths in /nix/store/xy4fq1xijps1hfmx0ggqh5i6mjxw0nys-varnish-6.1.1-dev
checking for references to /build in /nix/store/xy4fq1xijps1hfmx0ggqh5i6mjxw0nys-varnish-6.1.1-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/0qm17nnc6g3f9phrzajaimp3v356yyz4-varnish-6.1.1-man
gzipping man pages under /nix/store/0qm17nnc6g3f9phrzajaimp3v356yyz4-varnish-6.1.1-man/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/0qm17nnc6g3f9phrzajaimp3v356yyz4-varnish-6.1.1-man
checking for references to /build in /nix/store/0qm17nnc6g3f9phrzajaimp3v356yyz4-varnish-6.1.1-man...
/nix/store/1nphz1wd1a3k9s42wssz4rdq4pba2v31-varnish-6.1.1
```
