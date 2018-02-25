From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brltty: 5.5 -> 5.6
Date: Sun, 25 Feb 2018 21:47:13 +0000
Message-ID: <35570.c368347901@nixpkgs.nixlore.dev>
In-Reply-To: <35570@nixpkgs.nixlore.dev>
References: <35570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35570#issuecomment-368347901
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35570&attempt_id=2f7ca627-af0f-4502-8bc4-c5fd744d40db)

Partial log (click to expand)
```
shrinking /nix/store/49apc8vsyvadjg56lklg96si5qcgkcg6-brltty-5.6/bin/brltty-trtxt
shrinking /nix/store/49apc8vsyvadjg56lklg96si5qcgkcg6-brltty-5.6/bin/brltty
shrinking /nix/store/49apc8vsyvadjg56lklg96si5qcgkcg6-brltty-5.6/bin/brltty-ctb
gzipping man pages under /nix/store/49apc8vsyvadjg56lklg96si5qcgkcg6-brltty-5.6/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/49apc8vsyvadjg56lklg96si5qcgkcg6-brltty-5.6/lib  /nix/store/49apc8vsyvadjg56lklg96si5qcgkcg6-brltty-5.6/bin
patching script interpreter paths in /nix/store/49apc8vsyvadjg56lklg96si5qcgkcg6-brltty-5.6
/nix/store/49apc8vsyvadjg56lklg96si5qcgkcg6-brltty-5.6/etc/brltty/Contraction/latex-access.ctb: interpreter directive changed from "/usr/bin/python" to "/nix/store/9yr86q335k2k5ccznfcxsw0dq11zrwsw-python3-3.6.4/bin/python"
checking for references to /build in /nix/store/49apc8vsyvadjg56lklg96si5qcgkcg6-brltty-5.6...
/nix/store/49apc8vsyvadjg56lklg96si5qcgkcg6-brltty-5.6
```
