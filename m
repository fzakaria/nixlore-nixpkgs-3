From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwdata: 0.308 -> 0.309
Date: Tue, 27 Feb 2018 05:05:08 +0000
Message-ID: <35727.c368748700@nixpkgs.nixlore.dev>
In-Reply-To: <35727@nixpkgs.nixlore.dev>
References: <35727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35727#issuecomment-368748700
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35727&attempt_id=c586c5ed-429b-48b4-82bf-d8b87a2dfb7e)

Partial log (click to expand)
```
done
mkdir -p -m 755 /nix/store/jid52565zlg8jhgqarln207dcj5g9njn-hwdata-0.309/lib/modprobe.d
install -m 644 -T blacklist.conf /nix/store/jid52565zlg8jhgqarln207dcj5g9njn-hwdata-0.309/lib/modprobe.d/dist-blacklist.conf
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jid52565zlg8jhgqarln207dcj5g9njn-hwdata-0.309
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jid52565zlg8jhgqarln207dcj5g9njn-hwdata-0.309/lib 
patching script interpreter paths in /nix/store/jid52565zlg8jhgqarln207dcj5g9njn-hwdata-0.309
checking for references to /tmp/nix-build-hwdata-0.309.drv-0 in /nix/store/jid52565zlg8jhgqarln207dcj5g9njn-hwdata-0.309...
/nix/store/jid52565zlg8jhgqarln207dcj5g9njn-hwdata-0.309
```
