From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wtf: init at 0.4.0
Date: Tue, 20 Nov 2018 22:31:16 +0000
Message-ID: <50860.c440452808@nixpkgs.nixlore.dev>
In-Reply-To: <50860@nixpkgs.nixlore.dev>
References: <50860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50860#issuecomment-440452808
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50860&attempt_id=6822377b-692b-4b59-bd82-075f775bf08c)

Attempted: wtf

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bxmag7s81yjawiizmr1mgg4sxrnvlklw-wtf-0.4.0-bin
shrinking /nix/store/bxmag7s81yjawiizmr1mgg4sxrnvlklw-wtf-0.4.0-bin/bin/wtf
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bxmag7s81yjawiizmr1mgg4sxrnvlklw-wtf-0.4.0-bin/bin
patching script interpreter paths in /nix/store/bxmag7s81yjawiizmr1mgg4sxrnvlklw-wtf-0.4.0-bin
checking for references to /build in /nix/store/bxmag7s81yjawiizmr1mgg4sxrnvlklw-wtf-0.4.0-bin...
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
/nix/store/bxmag7s81yjawiizmr1mgg4sxrnvlklw-wtf-0.4.0-bin
```
