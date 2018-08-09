From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwdata: 0.313 -> 0.314
Date: Thu, 09 Aug 2018 18:09:38 +0000
Message-ID: <44826.c411847450@nixpkgs.nixlore.dev>
In-Reply-To: <44826@nixpkgs.nixlore.dev>
References: <44826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44826#issuecomment-411847450
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44826&attempt_id=2dab3595-4438-4272-b6f9-1968d40dc17d)

Attempted: hwdata

Partial log (click to expand)
```
done
mkdir -p -m 755 /nix/store/f6zxqq0z14zjdl09p7zv492pmw400aj4-hwdata-0.314/lib/modprobe.d
install -m 644 -T blacklist.conf /nix/store/f6zxqq0z14zjdl09p7zv492pmw400aj4-hwdata-0.314/lib/modprobe.d/dist-blacklist.conf
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f6zxqq0z14zjdl09p7zv492pmw400aj4-hwdata-0.314
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f6zxqq0z14zjdl09p7zv492pmw400aj4-hwdata-0.314/lib
patching script interpreter paths in /nix/store/f6zxqq0z14zjdl09p7zv492pmw400aj4-hwdata-0.314
checking for references to /build in /nix/store/f6zxqq0z14zjdl09p7zv492pmw400aj4-hwdata-0.314...
/nix/store/f6zxqq0z14zjdl09p7zv492pmw400aj4-hwdata-0.314
```
