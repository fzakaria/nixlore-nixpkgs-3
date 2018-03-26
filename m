From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcat-openbsd: fix w/musl by providing b64_ntop
Date: Mon, 26 Mar 2018 17:55:37 +0000
Message-ID: <37819.c376255370@nixpkgs.nixlore.dev>
In-Reply-To: <37819@nixpkgs.nixlore.dev>
References: <37819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37819#issuecomment-376255370
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37819&attempt_id=ffa28a41-bccd-4212-bcc3-f556f7ef075f)

Attempted: netcat-openbsd

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/amwmcqy4b6ndczd6qwhfwh6mgl8nxr4a-netcat-openbsd-1.187
shrinking /nix/store/amwmcqy4b6ndczd6qwhfwh6mgl8nxr4a-netcat-openbsd-1.187/bin/nc
gzipping man pages under /nix/store/amwmcqy4b6ndczd6qwhfwh6mgl8nxr4a-netcat-openbsd-1.187/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/amwmcqy4b6ndczd6qwhfwh6mgl8nxr4a-netcat-openbsd-1.187/bin
patching script interpreter paths in /nix/store/amwmcqy4b6ndczd6qwhfwh6mgl8nxr4a-netcat-openbsd-1.187
checking for references to /build in /nix/store/amwmcqy4b6ndczd6qwhfwh6mgl8nxr4a-netcat-openbsd-1.187...
/nix/store/amwmcqy4b6ndczd6qwhfwh6mgl8nxr4a-netcat-openbsd-1.187
```
