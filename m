From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperfine: 1.1.0 -> 1.3.0
Date: Tue, 02 Oct 2018 21:39:18 +0000
Message-ID: <47521.c426439811@nixpkgs.nixlore.dev>
In-Reply-To: <47521@nixpkgs.nixlore.dev>
References: <47521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47521#issuecomment-426439811
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47521&attempt_id=eabdf1bc-3928-4db5-85ca-5f052e0738cf)

Attempted: hyperfine

Partial log (click to expand)
```
test hyperfine::outlier_detection::test_detect_outliers ... ok

test result: ok. 5 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out

installing
post-installation fixup
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/y1rvpmzipmymb3n9smkvd3av23crc99v-hyperfine-1.3.0/bin
patching script interpreter paths in /nix/store/y1rvpmzipmymb3n9smkvd3av23crc99v-hyperfine-1.3.0
/nix/store/y1rvpmzipmymb3n9smkvd3av23crc99v-hyperfine-1.3.0
```
