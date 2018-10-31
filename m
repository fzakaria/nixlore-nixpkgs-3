From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openh264: 1.7.0 -> 1.8.0
Date: Wed, 31 Oct 2018 19:33:04 +0000
Message-ID: <49544.c434818829@nixpkgs.nixlore.dev>
In-Reply-To: <49544@nixpkgs.nixlore.dev>
References: <49544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49544#issuecomment-434818829
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49544&attempt_id=d1a5d95a-733c-4e0e-951e-d47bd9009e04)

Attempted: mediastreamer-openh264

The following builds were skipped because they don't evaluate on aarch64-linux: linphone

Partial log (click to expand)
```
-- Installing: /nix/store/3g28xyp08i22qkj7zyqwq83d5r31r96i-mediastreamer-openh264-0.0pre20160801/lib/mediastreamer/plugins/libmsopenh264.so
-- Set runtime path of "/nix/store/3g28xyp08i22qkj7zyqwq83d5r31r96i-mediastreamer-openh264-0.0pre20160801/lib/mediastreamer/plugins/libmsopenh264.so" to "/nix/store/3g28xyp08i22qkj7zyqwq83d5r31r96i-mediastreamer-openh264-0.0pre20160801/lib"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3g28xyp08i22qkj7zyqwq83d5r31r96i-mediastreamer-openh264-0.0pre20160801
shrinking /nix/store/3g28xyp08i22qkj7zyqwq83d5r31r96i-mediastreamer-openh264-0.0pre20160801/lib/mediastreamer/plugins/libmsopenh264.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3g28xyp08i22qkj7zyqwq83d5r31r96i-mediastreamer-openh264-0.0pre20160801/lib
patching script interpreter paths in /nix/store/3g28xyp08i22qkj7zyqwq83d5r31r96i-mediastreamer-openh264-0.0pre20160801
checking for references to /build in /nix/store/3g28xyp08i22qkj7zyqwq83d5r31r96i-mediastreamer-openh264-0.0pre20160801...
/nix/store/3g28xyp08i22qkj7zyqwq83d5r31r96i-mediastreamer-openh264-0.0pre20160801
```
