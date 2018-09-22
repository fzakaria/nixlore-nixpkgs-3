From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: don't use gcc on darwin
Date: Sat, 22 Sep 2018 21:02:36 +0000
Message-ID: <47189.c423773225@nixpkgs.nixlore.dev>
In-Reply-To: <47189@nixpkgs.nixlore.dev>
References: <47189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47189#issuecomment-423773225
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47189&attempt_id=c6c9394b-19cd-4105-bde5-2db737044a94)

Attempted: ffmpeg

Partial log (click to expand)
```
  /nix/store/vyd0fwkb8r04lmkhvjf4q4pm8jb4pchq-ffmpeg-3.4.4
  /nix/store/wxgrm714pg31iqr52l0lv8v0g8bhzxgb-lame-3.100-lib
  /nix/store/xp9lrd4sh3v4x0xg7qnbwdfjf20rhn3c-libva-2.1.0
copying path '/nix/store/wxgrm714pg31iqr52l0lv8v0g8bhzxgb-lame-3.100-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/fj48im5m76lmazrzwzs0fn2d8yqb4y3r-libvdpau-1.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/xp9lrd4sh3v4x0xg7qnbwdfjf20rhn3c-libva-2.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/kjphxrq2krd0rdlcb4skwc1p0k5nbira-soxr-0.1.3' from 'https://cache.nixos.org'...
copying path '/nix/store/vyd0fwkb8r04lmkhvjf4q4pm8jb4pchq-ffmpeg-3.4.4' from 'https://cache.nixos.org'...
copying path '/nix/store/3274k30sa4zfcprgy37dv4nazyal4lnj-ffmpeg-3.4.4-bin' from 'https://cache.nixos.org'...
/nix/store/3274k30sa4zfcprgy37dv4nazyal4lnj-ffmpeg-3.4.4-bin
```
