From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webrtc-audio-processing: 0.3 -> 0.3.1
Date: Wed, 08 Aug 2018 08:04:00 +0000
Message-ID: <44680.c411322553@nixpkgs.nixlore.dev>
In-Reply-To: <44680@nixpkgs.nixlore.dev>
References: <44680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44680#issuecomment-411322553
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44680&attempt_id=6bb06e57-5d33-4bb2-8b32-d644f1e47bd6)

Attempted: webrtc-audio-processing

Partial log (click to expand)
```
make[2]: Leaving directory '/build/webrtc-audio-processing-0.3.1'
make[1]: Leaving directory '/build/webrtc-audio-processing-0.3.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zwpizssdngqwan54s1ramkdp8aid49r0-webrtc-audio-processing-0.3.1
shrinking /nix/store/zwpizssdngqwan54s1ramkdp8aid49r0-webrtc-audio-processing-0.3.1/lib/libwebrtc_audio_processing.so.1.0.0
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zwpizssdngqwan54s1ramkdp8aid49r0-webrtc-audio-processing-0.3.1/lib
patching script interpreter paths in /nix/store/zwpizssdngqwan54s1ramkdp8aid49r0-webrtc-audio-processing-0.3.1
checking for references to /build in /nix/store/zwpizssdngqwan54s1ramkdp8aid49r0-webrtc-audio-processing-0.3.1...
/nix/store/zwpizssdngqwan54s1ramkdp8aid49r0-webrtc-audio-processing-0.3.1
```
