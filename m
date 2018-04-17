From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add userdb support to PAM
Date: Tue, 17 Apr 2018 02:33:01 +0000
Message-ID: <39006.c381812016@nixpkgs.nixlore.dev>
In-Reply-To: <39006@nixpkgs.nixlore.dev>
References: <39006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39006#issuecomment-381812016
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39006&attempt_id=5d195b94-9c29-486a-a1cf-d4b15d253749)

Attempted: db, pam

Partial log (click to expand)
```
strip is /nix/store/65ir27a74jycbnjfn1w6n5z701js27di-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/x6fwxhpgr34lhhdnw3whcpy49riqg9g9-linux-pam-1.3.0-doc
checking for references to /build in /nix/store/x6fwxhpgr34lhhdnw3whcpy49riqg9g9-linux-pam-1.3.0-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/i0pkzj6qsvlg2v09z3rpcds4cjhczi4b-linux-pam-1.3.0-man
gzipping man pages under /nix/store/i0pkzj6qsvlg2v09z3rpcds4cjhczi4b-linux-pam-1.3.0-man/share/man/
strip is /nix/store/65ir27a74jycbnjfn1w6n5z701js27di-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/i0pkzj6qsvlg2v09z3rpcds4cjhczi4b-linux-pam-1.3.0-man
checking for references to /build in /nix/store/i0pkzj6qsvlg2v09z3rpcds4cjhczi4b-linux-pam-1.3.0-man...
/nix/store/pjhczk71nx6s6fqmy2d5a67zym1l02f0-db-5.3.28
/nix/store/4rziw1h37f5iw5hfahx3mi0d2dd9xxja-linux-pam-1.3.0
```
