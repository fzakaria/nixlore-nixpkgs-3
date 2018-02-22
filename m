From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tectonic: 0.1.6 -> 0.1.7
Date: Thu, 22 Feb 2018 21:45:36 +0000
Message-ID: <35365.c367832934@nixpkgs.nixlore.dev>
In-Reply-To: <35365@nixpkgs.nixlore.dev>
References: <35365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35365#issuecomment-367832934
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35365&attempt_id=2553e621-80a9-4489-92a1-d8d7aa70a60b)

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/native'
cp: -r not specified; omitting directory 'target/release/examples'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/aydl596y2x1qmfdkf27jxnrn1nynafsb-tectonic-0.1.7
shrinking /nix/store/aydl596y2x1qmfdkf27jxnrn1nynafsb-tectonic-0.1.7/bin/tectonic
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/aydl596y2x1qmfdkf27jxnrn1nynafsb-tectonic-0.1.7/bin 
patching script interpreter paths in /nix/store/aydl596y2x1qmfdkf27jxnrn1nynafsb-tectonic-0.1.7
checking for references to /tmp/nix-build-tectonic-0.1.7.drv-0 in /nix/store/aydl596y2x1qmfdkf27jxnrn1nynafsb-tectonic-0.1.7...
/nix/store/aydl596y2x1qmfdkf27jxnrn1nynafsb-tectonic-0.1.7
```
