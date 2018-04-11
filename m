From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwdata: 0.310 -> 0.311
Date: Wed, 11 Apr 2018 06:28:35 +0000
Message-ID: <38726.c380341907@nixpkgs.nixlore.dev>
In-Reply-To: <38726@nixpkgs.nixlore.dev>
References: <38726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38726#issuecomment-380341907
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38726&attempt_id=1a6a893b-0883-4c11-a9ea-765e28c27e36)

Attempted: hwdata

Partial log (click to expand)
```
done
mkdir -p -m 755 /nix/store/gfaiffnb4k4pmszbnv41jxmibvd07v1w-hwdata-0.311/lib/modprobe.d
install -m 644 -T blacklist.conf /nix/store/gfaiffnb4k4pmszbnv41jxmibvd07v1w-hwdata-0.311/lib/modprobe.d/dist-blacklist.conf
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gfaiffnb4k4pmszbnv41jxmibvd07v1w-hwdata-0.311
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gfaiffnb4k4pmszbnv41jxmibvd07v1w-hwdata-0.311/lib
patching script interpreter paths in /nix/store/gfaiffnb4k4pmszbnv41jxmibvd07v1w-hwdata-0.311
checking for references to /tmp/nix-build-hwdata-0.311.drv-0 in /nix/store/gfaiffnb4k4pmszbnv41jxmibvd07v1w-hwdata-0.311...
/nix/store/gfaiffnb4k4pmszbnv41jxmibvd07v1w-hwdata-0.311
```
