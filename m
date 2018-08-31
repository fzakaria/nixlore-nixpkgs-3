From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] augeas: 1.10.1 -> 1.11.0
Date: Fri, 31 Aug 2018 06:24:07 +0000
Message-ID: <45848.c417564661@nixpkgs.nixlore.dev>
In-Reply-To: <45848@nixpkgs.nixlore.dev>
References: <45848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45848#issuecomment-417564661
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45848&attempt_id=57708f1b-225b-4e70-81cc-548f5815a057)

Attempted: augeas

Partial log (click to expand)
```
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/mkdir -p '/nix/store/xmb4c5vdq2dspx8rz0cmn3rbzxrgpdkc-augeas-1.11.0/lib/pkgconfig'
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/install -c -m 644 augeas.pc '/nix/store/xmb4c5vdq2dspx8rz0cmn3rbzxrgpdkc-augeas-1.11.0/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-augeas-1.11.0.drv-0/augeas-1.11.0'
make[1]: Leaving directory '/private/tmp/nix-build-augeas-1.11.0.drv-0/augeas-1.11.0'
post-installation fixup
gzipping man pages under /nix/store/xmb4c5vdq2dspx8rz0cmn3rbzxrgpdkc-augeas-1.11.0/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/xmb4c5vdq2dspx8rz0cmn3rbzxrgpdkc-augeas-1.11.0/lib  /nix/store/xmb4c5vdq2dspx8rz0cmn3rbzxrgpdkc-augeas-1.11.0/bin
patching script interpreter paths in /nix/store/xmb4c5vdq2dspx8rz0cmn3rbzxrgpdkc-augeas-1.11.0
/nix/store/xmb4c5vdq2dspx8rz0cmn3rbzxrgpdkc-augeas-1.11.0
```
