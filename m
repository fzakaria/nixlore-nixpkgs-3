From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg-full: Added libaom. Needed for AV1 encoder.
Date: Wed, 01 Aug 2018 14:11:12 +0000
Message-ID: <43789.c409588641@nixpkgs.nixlore.dev>
In-Reply-To: <43789@nixpkgs.nixlore.dev>
References: <43789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43789#issuecomment-409588641
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43789&attempt_id=2953d73c-2de9-4cfb-b225-667cf1903249)

Attempted: ffmpeg-full

Partial log (click to expand)
```
shrinking /nix/store/6czqk31jjw8kf33r9iqhq60lpa5ndga4-ffmpeg-full-4.0.1/lib/libavfilter.so.7.16.100
shrinking /nix/store/6czqk31jjw8kf33r9iqhq60lpa5ndga4-ffmpeg-full-4.0.1/lib/libavdevice.so.58.3.100
shrinking /nix/store/6czqk31jjw8kf33r9iqhq60lpa5ndga4-ffmpeg-full-4.0.1/lib/libavresample.so.4.0.0
shrinking /nix/store/6czqk31jjw8kf33r9iqhq60lpa5ndga4-ffmpeg-full-4.0.1/lib/libswscale.so.5.1.100
gzipping man pages under /nix/store/6czqk31jjw8kf33r9iqhq60lpa5ndga4-ffmpeg-full-4.0.1/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6czqk31jjw8kf33r9iqhq60lpa5ndga4-ffmpeg-full-4.0.1/lib  /nix/store/6czqk31jjw8kf33r9iqhq60lpa5ndga4-ffmpeg-full-4.0.1/bin
patching script interpreter paths in /nix/store/6czqk31jjw8kf33r9iqhq60lpa5ndga4-ffmpeg-full-4.0.1
checking for references to /build in /nix/store/6czqk31jjw8kf33r9iqhq60lpa5ndga4-ffmpeg-full-4.0.1...
/nix/store/6czqk31jjw8kf33r9iqhq60lpa5ndga4-ffmpeg-full-4.0.1
```
