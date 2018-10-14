From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cedille: init at v1.0.0
Date: Sun, 14 Oct 2018 19:34:37 +0000
Message-ID: <48288.c429655348@nixpkgs.nixlore.dev>
In-Reply-To: <48288@nixpkgs.nixlore.dev>
References: <48288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48288#issuecomment-429655348
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48288&attempt_id=c32d8644-6731-49b0-88b7-57d194cbba8b)

Attempted: agdaIowaStdlib, cedille

Partial log (click to expand)
```
agda  -v 0 vector-test.agda
agda  -v 0 vector-sort.agda
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/x4grq4nk1z3p49zlnbqhy3yqdmaai9bb-agda-iowa-stdlib-1.4.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/x4grq4nk1z3p49zlnbqhy3yqdmaai9bb-agda-iowa-stdlib-1.4.0
checking for references to /build in /nix/store/x4grq4nk1z3p49zlnbqhy3yqdmaai9bb-agda-iowa-stdlib-1.4.0...
/nix/store/x4grq4nk1z3p49zlnbqhy3yqdmaai9bb-agda-iowa-stdlib-1.4.0
/nix/store/hhbys81xvj0fsxz4gi4v8kf09mq06cp4-cedille-1.0.0
```
