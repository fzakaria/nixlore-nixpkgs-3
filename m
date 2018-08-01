From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg-full: Added libaom. Needed for AV1 encoder.
Date: Wed, 01 Aug 2018 14:11:09 +0000
Message-ID: <43789.c409588622@nixpkgs.nixlore.dev>
In-Reply-To: <43789@nixpkgs.nixlore.dev>
References: <43789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43789#issuecomment-409588622
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43789&attempt_id=53172d01-604a-4f5b-8247-7aceaa392b5d)

Attempted: ffmpeg-full

Partial log (click to expand)
```
/nix/store/xgkiw4m7n51afb3cspg6ipszn6ghfmvy-ffmpeg-full-4.0.1/lib/libavformat.58.12.100.dylib: fixing dylib
/nix/store/xgkiw4m7n51afb3cspg6ipszn6ghfmvy-ffmpeg-full-4.0.1/lib/libavutil.56.14.100.dylib: fixing dylib
/nix/store/xgkiw4m7n51afb3cspg6ipszn6ghfmvy-ffmpeg-full-4.0.1/lib/libavcodec.58.18.100.dylib: fixing dylib
/nix/store/xgkiw4m7n51afb3cspg6ipszn6ghfmvy-ffmpeg-full-4.0.1/lib/libswresample.3.1.100.dylib: fixing dylib
/nix/store/xgkiw4m7n51afb3cspg6ipszn6ghfmvy-ffmpeg-full-4.0.1/lib/libavresample.4.0.0.dylib: fixing dylib
/nix/store/xgkiw4m7n51afb3cspg6ipszn6ghfmvy-ffmpeg-full-4.0.1/lib/libpostproc.55.1.100.dylib: fixing dylib
/nix/store/xgkiw4m7n51afb3cspg6ipszn6ghfmvy-ffmpeg-full-4.0.1/lib/libavdevice.58.3.100.dylib: fixing dylib
/nix/store/xgkiw4m7n51afb3cspg6ipszn6ghfmvy-ffmpeg-full-4.0.1/lib/libswscale.5.1.100.dylib: fixing dylib
/nix/store/xgkiw4m7n51afb3cspg6ipszn6ghfmvy-ffmpeg-full-4.0.1/lib/libavfilter.7.16.100.dylib: fixing dylib
/nix/store/xgkiw4m7n51afb3cspg6ipszn6ghfmvy-ffmpeg-full-4.0.1
```
