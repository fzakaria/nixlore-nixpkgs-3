From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlterm: 3.8.4 -> 3.8.6
Date: Thu, 14 Jun 2018 11:20:54 +0000
Message-ID: <41993.c397260481@nixpkgs.nixlore.dev>
In-Reply-To: <41993@nixpkgs.nixlore.dev>
References: <41993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41993#issuecomment-397260481
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41993&attempt_id=0402e728-3f14-461e-b391-f5af9e080c41)

Attempted: mlterm

Partial log (click to expand)
```
shrinking /nix/store/cnd6g02yhgk057jqccc3hm2smsb42vzw-mlterm-3.8.6/lib/mef/libmef_kokr.so
shrinking /nix/store/cnd6g02yhgk057jqccc3hm2smsb42vzw-mlterm-3.8.6/lib/mef/libmef_jajp.so
shrinking /nix/store/cnd6g02yhgk057jqccc3hm2smsb42vzw-mlterm-3.8.6/lib/libmef.so.2.0.0
shrinking /nix/store/cnd6g02yhgk057jqccc3hm2smsb42vzw-mlterm-3.8.6/lib/libpobl.so.1.0.0
gzipping man pages under /nix/store/cnd6g02yhgk057jqccc3hm2smsb42vzw-mlterm-3.8.6/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cnd6g02yhgk057jqccc3hm2smsb42vzw-mlterm-3.8.6/lib  /nix/store/cnd6g02yhgk057jqccc3hm2smsb42vzw-mlterm-3.8.6/libexec  /nix/store/cnd6g02yhgk057jqccc3hm2smsb42vzw-mlterm-3.8.6/bin
patching script interpreter paths in /nix/store/cnd6g02yhgk057jqccc3hm2smsb42vzw-mlterm-3.8.6
checking for references to /build in /nix/store/cnd6g02yhgk057jqccc3hm2smsb42vzw-mlterm-3.8.6...
/nix/store/cnd6g02yhgk057jqccc3hm2smsb42vzw-mlterm-3.8.6
```
