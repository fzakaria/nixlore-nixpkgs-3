From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frostwire-bin: 6.7.2 -> 6.7.4
Date: Tue, 16 Oct 2018 05:53:01 +0000
Message-ID: <48518.c430109917@nixpkgs.nixlore.dev>
In-Reply-To: <48518@nixpkgs.nixlore.dev>
References: <48518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48518#issuecomment-430109917
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48518&attempt_id=1ec02197-1787-48aa-a39e-15b83bb75dd7)

Attempted: frostwire-bin

Partial log (click to expand)
```
shrinking /nix/store/0lbrcdl9nc0ilbrzxq01gsm0ak6x9wrx-frostwire-6.7.4/share/java/libSystemUtilities.so
shrinking /nix/store/0lbrcdl9nc0ilbrzxq01gsm0ak6x9wrx-frostwire-6.7.4/share/java/libSystemUtilitiesX86.so
shrinking /nix/store/0lbrcdl9nc0ilbrzxq01gsm0ak6x9wrx-frostwire-6.7.4/share/java/libjlibtorrent.so
shrinking /nix/store/0lbrcdl9nc0ilbrzxq01gsm0ak6x9wrx-frostwire-6.7.4/share/java/libjlibtorrentX86.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0lbrcdl9nc0ilbrzxq01gsm0ak6x9wrx-frostwire-6.7.4/bin
patching script interpreter paths in /nix/store/0lbrcdl9nc0ilbrzxq01gsm0ak6x9wrx-frostwire-6.7.4
/nix/store/0lbrcdl9nc0ilbrzxq01gsm0ak6x9wrx-frostwire-6.7.4/share/java/frostwire: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/0lbrcdl9nc0ilbrzxq01gsm0ak6x9wrx-frostwire-6.7.4...
/nix/store/0lbrcdl9nc0ilbrzxq01gsm0ak6x9wrx-frostwire-6.7.4
```
