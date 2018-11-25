From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: enable subtitles filter
Date: Sun, 25 Nov 2018 04:09:54 +0000
Message-ID: <50996.c441413858@nixpkgs.nixlore.dev>
In-Reply-To: <50996@nixpkgs.nixlore.dev>
References: <50996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50996#issuecomment-441413858
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50996&attempt_id=6452605a-35b8-4a18-9565-323d51099f0a)

Attempted: ffmpeg

Partial log (click to expand)
```
gzipping man pages under /nix/store/1g71pfmbx06vfh1d0m0mpncxfqnaj8jd-ffmpeg-3.4.4-man/share/man/
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/1g71pfmbx06vfh1d0m0mpncxfqnaj8jd-ffmpeg-3.4.4-man
checking for references to /build in /nix/store/1g71pfmbx06vfh1d0m0mpncxfqnaj8jd-ffmpeg-3.4.4-man...
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
Moving /nix/store/h92d2y8mx65ihnq7c9zv6gqv0kvmhfai-ffmpeg-3.4.4/bin to /nix/store/mn6y0wjn8s5srfn22mfnwkldf26qis3c-ffmpeg-3.4.4-bin/bin
rmdir: failed to remove '/nix/store/h92d2y8mx65ihnq7c9zv6gqv0kvmhfai-ffmpeg-3.4.4': Directory not empty
Moving /nix/store/h92d2y8mx65ihnq7c9zv6gqv0kvmhfai-ffmpeg-3.4.4/share/ffmpeg/examples to /nix/store/qaynzwmxzs4ncq28v4sknbidirm4i0wh-ffmpeg-3.4.4-doc/share/ffmpeg/examples
rmdir: failed to remove '/nix/store/h92d2y8mx65ihnq7c9zv6gqv0kvmhfai-ffmpeg-3.4.4/share/ffmpeg': Directory not empty
/nix/store/mn6y0wjn8s5srfn22mfnwkldf26qis3c-ffmpeg-3.4.4-bin
```
