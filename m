From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg-full: Added libaom. Needed for AV1 encoder.
Date: Wed, 01 Aug 2018 14:52:27 +0000
Message-ID: <43789.c409603079@nixpkgs.nixlore.dev>
In-Reply-To: <43789@nixpkgs.nixlore.dev>
References: <43789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43789#issuecomment-409603079
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43789&attempt_id=ff4bf86c-404e-4e69-a76d-e1b82aa22f2b)

Attempted: ffmpeg-full

Partial log (click to expand)
```
shrinking /nix/store/cb1ggzs9iq6m6iag1i0rqf8yf92kfpz6-ffmpeg-full-4.0.1/lib/libavcodec.so.58.18.100
shrinking /nix/store/cb1ggzs9iq6m6iag1i0rqf8yf92kfpz6-ffmpeg-full-4.0.1/lib/libavformat.so.58.12.100
shrinking /nix/store/cb1ggzs9iq6m6iag1i0rqf8yf92kfpz6-ffmpeg-full-4.0.1/lib/libavfilter.so.7.16.100
shrinking /nix/store/cb1ggzs9iq6m6iag1i0rqf8yf92kfpz6-ffmpeg-full-4.0.1/lib/libavdevice.so.58.3.100
gzipping man pages under /nix/store/cb1ggzs9iq6m6iag1i0rqf8yf92kfpz6-ffmpeg-full-4.0.1/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cb1ggzs9iq6m6iag1i0rqf8yf92kfpz6-ffmpeg-full-4.0.1/lib  /nix/store/cb1ggzs9iq6m6iag1i0rqf8yf92kfpz6-ffmpeg-full-4.0.1/bin
patching script interpreter paths in /nix/store/cb1ggzs9iq6m6iag1i0rqf8yf92kfpz6-ffmpeg-full-4.0.1
checking for references to /build in /nix/store/cb1ggzs9iq6m6iag1i0rqf8yf92kfpz6-ffmpeg-full-4.0.1...
/nix/store/cb1ggzs9iq6m6iag1i0rqf8yf92kfpz6-ffmpeg-full-4.0.1
```
