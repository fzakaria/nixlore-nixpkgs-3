From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwdata: 0.311 -> 0.312
Date: Mon, 07 May 2018 10:11:55 +0000
Message-ID: <40099.c387021066@nixpkgs.nixlore.dev>
In-Reply-To: <40099@nixpkgs.nixlore.dev>
References: <40099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40099#issuecomment-387021066
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40099&attempt_id=81efb56f-c73d-40fd-a527-b51f471a88c7)

Attempted: hwdata

Partial log (click to expand)
```
done
mkdir -p -m 755 /nix/store/i68124jz5d8p0ncanxlq7ixkwwyllrb9-hwdata-0.312/lib/modprobe.d
install -m 644 -T blacklist.conf /nix/store/i68124jz5d8p0ncanxlq7ixkwwyllrb9-hwdata-0.312/lib/modprobe.d/dist-blacklist.conf
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i68124jz5d8p0ncanxlq7ixkwwyllrb9-hwdata-0.312
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i68124jz5d8p0ncanxlq7ixkwwyllrb9-hwdata-0.312/lib
patching script interpreter paths in /nix/store/i68124jz5d8p0ncanxlq7ixkwwyllrb9-hwdata-0.312
checking for references to /build in /nix/store/i68124jz5d8p0ncanxlq7ixkwwyllrb9-hwdata-0.312...
/nix/store/i68124jz5d8p0ncanxlq7ixkwwyllrb9-hwdata-0.312
```
