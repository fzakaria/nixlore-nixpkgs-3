From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbc: 2.9.5 -> 2.9.9
Date: Sun, 25 Feb 2018 22:14:06 +0000
Message-ID: <35583.c368350028@nixpkgs.nixlore.dev>
In-Reply-To: <35583@nixpkgs.nixlore.dev>
References: <35583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35583#issuecomment-368350028
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35583&attempt_id=c149650d-4213-4528-bd3a-49fbb3743006)

Partial log (click to expand)
```
shrinking /nix/store/jcwmm6ax246vk2v3fajxnybarpmppk45-cbc-2.9.9/lib/libClpSolver.so.1.13.11
shrinking /nix/store/jcwmm6ax246vk2v3fajxnybarpmppk45-cbc-2.9.9/lib/libClp.so.1.13.11
shrinking /nix/store/jcwmm6ax246vk2v3fajxnybarpmppk45-cbc-2.9.9/lib/libOsiCommonTests.so.1.12.9
shrinking /nix/store/jcwmm6ax246vk2v3fajxnybarpmppk45-cbc-2.9.9/lib/libOsi.so.1.12.9
shrinking /nix/store/jcwmm6ax246vk2v3fajxnybarpmppk45-cbc-2.9.9/lib/libCoinUtils.so.3.10.14
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jcwmm6ax246vk2v3fajxnybarpmppk45-cbc-2.9.9/lib  /nix/store/jcwmm6ax246vk2v3fajxnybarpmppk45-cbc-2.9.9/bin
patching script interpreter paths in /nix/store/jcwmm6ax246vk2v3fajxnybarpmppk45-cbc-2.9.9
checking for references to /build in /nix/store/jcwmm6ax246vk2v3fajxnybarpmppk45-cbc-2.9.9...
/nix/store/jcwmm6ax246vk2v3fajxnybarpmppk45-cbc-2.9.9
```
