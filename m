From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: don't use gcc on darwin
Date: Sat, 22 Sep 2018 21:10:08 +0000
Message-ID: <47189.c423773680@nixpkgs.nixlore.dev>
In-Reply-To: <47189@nixpkgs.nixlore.dev>
References: <47189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47189#issuecomment-423773680
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47189&attempt_id=f519c467-dc72-46bf-9229-7460e0a050c9)

Attempted: ffmpeg

Partial log (click to expand)
```
find: '/nix/store/5slnycwlcjn08i36cbbnkdh5csn2sw5a-ffmpeg-3.4.4-doc': No such file or directory
find: '/nix/store/5slnycwlcjn08i36cbbnkdh5csn2sw5a-ffmpeg-3.4.4-doc': No such file or directory
find: '/nix/store/5slnycwlcjn08i36cbbnkdh5csn2sw5a-ffmpeg-3.4.4-doc': No such file or directory
find: '/nix/store/5slnycwlcjn08i36cbbnkdh5csn2sw5a-ffmpeg-3.4.4-doc': No such file or directory
find: '/nix/store/5slnycwlcjn08i36cbbnkdh5csn2sw5a-ffmpeg-3.4.4-doc': No such file or directory
Moving /nix/store/0s9kjf01ny3f0zpadng4djkc0al7q5rz-ffmpeg-3.4.4/bin to /nix/store/jrcgmv9n0bjkbrwzm0zixxx5mvmkvzhd-ffmpeg-3.4.4-bin/bin
rmdir: failed to remove '/nix/store/0s9kjf01ny3f0zpadng4djkc0al7q5rz-ffmpeg-3.4.4': Directory not empty
Moving /nix/store/0s9kjf01ny3f0zpadng4djkc0al7q5rz-ffmpeg-3.4.4/share/ffmpeg/examples to /nix/store/5slnycwlcjn08i36cbbnkdh5csn2sw5a-ffmpeg-3.4.4-doc/share/ffmpeg/examples
rmdir: failed to remove '/nix/store/0s9kjf01ny3f0zpadng4djkc0al7q5rz-ffmpeg-3.4.4/share/ffmpeg': Directory not empty
/nix/store/jrcgmv9n0bjkbrwzm0zixxx5mvmkvzhd-ffmpeg-3.4.4-bin
```
