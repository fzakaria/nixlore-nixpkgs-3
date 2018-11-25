From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: enable subtitles filter
Date: Sun, 25 Nov 2018 03:51:48 +0000
Message-ID: <50996.c441413292@nixpkgs.nixlore.dev>
In-Reply-To: <50996@nixpkgs.nixlore.dev>
References: <50996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50996#issuecomment-441413292
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50996&attempt_id=f41ab334-6fbb-4d28-9433-42840b11802d)

Attempted: ffmpeg

Partial log (click to expand)
```
find: '/nix/store/m5bwkqpb5h8r8aql1xivfak88q2ifwnr-ffmpeg-3.4.4-doc': No such file or directory
find: '/nix/store/m5bwkqpb5h8r8aql1xivfak88q2ifwnr-ffmpeg-3.4.4-doc': No such file or directory
find: '/nix/store/m5bwkqpb5h8r8aql1xivfak88q2ifwnr-ffmpeg-3.4.4-doc': No such file or directory
find: '/nix/store/m5bwkqpb5h8r8aql1xivfak88q2ifwnr-ffmpeg-3.4.4-doc': No such file or directory
find: '/nix/store/m5bwkqpb5h8r8aql1xivfak88q2ifwnr-ffmpeg-3.4.4-doc': No such file or directory
Moving /nix/store/2liy6mwcmj2r2w0f27xvgmrvij5f81g4-ffmpeg-3.4.4/bin to /nix/store/ascahv59ah3zxxgzslznw5s6wgjhz527-ffmpeg-3.4.4-bin/bin
rmdir: failed to remove '/nix/store/2liy6mwcmj2r2w0f27xvgmrvij5f81g4-ffmpeg-3.4.4': Directory not empty
Moving /nix/store/2liy6mwcmj2r2w0f27xvgmrvij5f81g4-ffmpeg-3.4.4/share/ffmpeg/examples to /nix/store/m5bwkqpb5h8r8aql1xivfak88q2ifwnr-ffmpeg-3.4.4-doc/share/ffmpeg/examples
rmdir: failed to remove '/nix/store/2liy6mwcmj2r2w0f27xvgmrvij5f81g4-ffmpeg-3.4.4/share/ffmpeg': Directory not empty
/nix/store/ascahv59ah3zxxgzslznw5s6wgjhz527-ffmpeg-3.4.4-bin
```
