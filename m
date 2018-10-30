From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: enable libdrm
Date: Tue, 30 Oct 2018 08:15:47 +0000
Message-ID: <49389.c434209474@nixpkgs.nixlore.dev>
In-Reply-To: <49389@nixpkgs.nixlore.dev>
References: <49389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49389#issuecomment-434209474
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49389&attempt_id=4b77f91c-d20e-49e6-8f10-6afeb2b79d2b)

Attempted: ffmpeg

Partial log (click to expand)
```
find: '/nix/store/pfn0n6jjcf4f5wpa3rpvflsffdczpjb1-ffmpeg-3.4.4-doc': No such file or directory
find: '/nix/store/pfn0n6jjcf4f5wpa3rpvflsffdczpjb1-ffmpeg-3.4.4-doc': No such file or directory
find: '/nix/store/pfn0n6jjcf4f5wpa3rpvflsffdczpjb1-ffmpeg-3.4.4-doc': No such file or directory
find: '/nix/store/pfn0n6jjcf4f5wpa3rpvflsffdczpjb1-ffmpeg-3.4.4-doc': No such file or directory
find: '/nix/store/pfn0n6jjcf4f5wpa3rpvflsffdczpjb1-ffmpeg-3.4.4-doc': No such file or directory
Moving /nix/store/1ic3j8dfyjz2r6l3r87l175dfyxqjc4s-ffmpeg-3.4.4/bin to /nix/store/3ih551cmhi8pbbfxydaxb91cn9jd9pm0-ffmpeg-3.4.4-bin/bin
rmdir: failed to remove '/nix/store/1ic3j8dfyjz2r6l3r87l175dfyxqjc4s-ffmpeg-3.4.4': Directory not empty
Moving /nix/store/1ic3j8dfyjz2r6l3r87l175dfyxqjc4s-ffmpeg-3.4.4/share/ffmpeg/examples to /nix/store/pfn0n6jjcf4f5wpa3rpvflsffdczpjb1-ffmpeg-3.4.4-doc/share/ffmpeg/examples
rmdir: failed to remove '/nix/store/1ic3j8dfyjz2r6l3r87l175dfyxqjc4s-ffmpeg-3.4.4/share/ffmpeg': Directory not empty
/nix/store/3ih551cmhi8pbbfxydaxb91cn9jd9pm0-ffmpeg-3.4.4-bin
```
