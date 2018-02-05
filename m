From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edid-decode: init at git-2017-09-18
Date: Mon, 05 Feb 2018 13:23:21 +0000
Message-ID: <34599.c363083060@nixpkgs.nixlore.dev>
In-Reply-To: <34599@nixpkgs.nixlore.dev>
References: <34599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34599#issuecomment-363083060
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34599&attempt_id=97930aed-e410-45aa-92a6-5e3b7757cfef)

Partial log (click to expand)
```
                          ^~
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3y08z3pn771c78r1wh0mm6r9l2xxk4hb-edid-decode-unstable
shrinking /nix/store/3y08z3pn771c78r1wh0mm6r9l2xxk4hb-edid-decode-unstable/bin/edid-decode
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3y08z3pn771c78r1wh0mm6r9l2xxk4hb-edid-decode-unstable/bin 
patching script interpreter paths in /nix/store/3y08z3pn771c78r1wh0mm6r9l2xxk4hb-edid-decode-unstable
checking for references to /tmp/nix-build-edid-decode-unstable.drv-0 in /nix/store/3y08z3pn771c78r1wh0mm6r9l2xxk4hb-edid-decode-unstable...
/nix/store/3y08z3pn771c78r1wh0mm6r9l2xxk4hb-edid-decode-unstable
```
