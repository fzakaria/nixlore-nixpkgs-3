From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] castxml: Fix build
Date: Sun, 09 Sep 2018 19:51:16 +0000
Message-ID: <46442.c419740392@nixpkgs.nixlore.dev>
In-Reply-To: <46442@nixpkgs.nixlore.dev>
References: <46442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46442#issuecomment-419740392
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46442&attempt_id=409356f7-7add-4e94-8a6b-f992a351ed2f)

Attempted: castxml

Partial log (click to expand)
```
-- Installing: /nix/store/hm2nwkyy7z0bc003w1np07n1xhsnrl6a-CastXML-20180403/share/doc/castxml/LICENSE
-- Installing: /nix/store/hm2nwkyy7z0bc003w1np07n1xhsnrl6a-CastXML-20180403/share/doc/castxml/NOTICE
-- Installing: /nix/store/hm2nwkyy7z0bc003w1np07n1xhsnrl6a-CastXML-20180403/bin/castxml
-- Installing: /nix/store/hm2nwkyy7z0bc003w1np07n1xhsnrl6a-CastXML-20180403/man/man1/castxml.1
post-installation fixup
moving /nix/store/hm2nwkyy7z0bc003w1np07n1xhsnrl6a-CastXML-20180403/man to /nix/store/hm2nwkyy7z0bc003w1np07n1xhsnrl6a-CastXML-20180403/share/man
gzipping man pages under /nix/store/hm2nwkyy7z0bc003w1np07n1xhsnrl6a-CastXML-20180403/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hm2nwkyy7z0bc003w1np07n1xhsnrl6a-CastXML-20180403/bin
patching script interpreter paths in /nix/store/hm2nwkyy7z0bc003w1np07n1xhsnrl6a-CastXML-20180403
```
