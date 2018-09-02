From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snakemake: init at 5.2.2
Date: Sun, 02 Sep 2018 14:51:33 +0000
Message-ID: <45730.c417936153@nixpkgs.nixlore.dev>
In-Reply-To: <45730@nixpkgs.nixlore.dev>
References: <45730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45730#issuecomment-417936153
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45730&attempt_id=f9eef455-1a22-4f44-b594-21ae1f8cd11d)

Attempted: snakemake

Partial log (click to expand)
```
/build/snakemake-5.2.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8y6ivbcxq5bs92i4nbsgc2ddcnbpnb6a-python3.6-snakemake-5.2.2
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8y6ivbcxq5bs92i4nbsgc2ddcnbpnb6a-python3.6-snakemake-5.2.2/lib  /nix/store/8y6ivbcxq5bs92i4nbsgc2ddcnbpnb6a-python3.6-snakemake-5.2.2/bin
patching script interpreter paths in /nix/store/8y6ivbcxq5bs92i4nbsgc2ddcnbpnb6a-python3.6-snakemake-5.2.2
checking for references to /build in /nix/store/8y6ivbcxq5bs92i4nbsgc2ddcnbpnb6a-python3.6-snakemake-5.2.2...
wrapping `/nix/store/8y6ivbcxq5bs92i4nbsgc2ddcnbpnb6a-python3.6-snakemake-5.2.2/bin/snakemake'...
wrapping `/nix/store/8y6ivbcxq5bs92i4nbsgc2ddcnbpnb6a-python3.6-snakemake-5.2.2/bin/snakemake-bash-completion'...
/nix/store/8y6ivbcxq5bs92i4nbsgc2ddcnbpnb6a-python3.6-snakemake-5.2.2
```
