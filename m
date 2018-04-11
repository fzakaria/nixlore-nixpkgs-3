From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwdata: 0.310 -> 0.311
Date: Wed, 11 Apr 2018 06:28:38 +0000
Message-ID: <38726.c380341917@nixpkgs.nixlore.dev>
In-Reply-To: <38726@nixpkgs.nixlore.dev>
References: <38726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38726#issuecomment-380341917
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38726&attempt_id=78eb6709-c77e-4e53-93f2-9ca1873f2ceb)

Attempted: hwdata

Partial log (click to expand)
```
done
mkdir -p -m 755 /nix/store/gzb7c7wvvazpjygvq2knplsxsj7i1f4i-hwdata-0.311/lib/modprobe.d
install -m 644 -T blacklist.conf /nix/store/gzb7c7wvvazpjygvq2knplsxsj7i1f4i-hwdata-0.311/lib/modprobe.d/dist-blacklist.conf
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gzb7c7wvvazpjygvq2knplsxsj7i1f4i-hwdata-0.311
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gzb7c7wvvazpjygvq2knplsxsj7i1f4i-hwdata-0.311/lib
patching script interpreter paths in /nix/store/gzb7c7wvvazpjygvq2knplsxsj7i1f4i-hwdata-0.311
checking for references to /build in /nix/store/gzb7c7wvvazpjygvq2knplsxsj7i1f4i-hwdata-0.311...
/nix/store/gzb7c7wvvazpjygvq2knplsxsj7i1f4i-hwdata-0.311
```
