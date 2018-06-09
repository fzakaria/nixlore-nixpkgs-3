From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tcsh: patch to fix w/musl
Date: Sat, 09 Jun 2018 08:28:25 +0000
Message-ID: <41740.c395951099@nixpkgs.nixlore.dev>
In-Reply-To: <41740@nixpkgs.nixlore.dev>
References: <41740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41740#issuecomment-395951099
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41740&attempt_id=fc11c2f2-3262-45aa-865c-0df5e9135284)

Attempted: tcsh

Partial log (click to expand)
```
chmod 755 /nix/store/wx1i83ha1iqafv7hdbdb6m5m5yrq9x76-tcsh-6.20.00/bin/tcsh
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wx1i83ha1iqafv7hdbdb6m5m5yrq9x76-tcsh-6.20.00
shrinking /nix/store/wx1i83ha1iqafv7hdbdb6m5m5yrq9x76-tcsh-6.20.00/bin/tcsh
gzipping man pages under /nix/store/wx1i83ha1iqafv7hdbdb6m5m5yrq9x76-tcsh-6.20.00/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wx1i83ha1iqafv7hdbdb6m5m5yrq9x76-tcsh-6.20.00/bin
patching script interpreter paths in /nix/store/wx1i83ha1iqafv7hdbdb6m5m5yrq9x76-tcsh-6.20.00
checking for references to /build in /nix/store/wx1i83ha1iqafv7hdbdb6m5m5yrq9x76-tcsh-6.20.00...
/nix/store/wx1i83ha1iqafv7hdbdb6m5m5yrq9x76-tcsh-6.20.00
```
