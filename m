From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvpx: 1.6.1 -> 1.7.0
Date: Sat, 21 Apr 2018 11:17:37 +0000
Message-ID: <37668.c383286177@nixpkgs.nixlore.dev>
In-Reply-To: <37668@nixpkgs.nixlore.dev>
References: <37668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37668#issuecomment-383286177
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37668&attempt_id=ca938a34-ac52-4a05-bc49-b60b6448678b)

Attempted: ffmpeg

Partial log (click to expand)
```
find: '/nix/store/fwwhr94chanc33b1a8rf94hlx89spc32-ffmpeg-3.4.2-doc': No such file or directory
find: '/nix/store/fwwhr94chanc33b1a8rf94hlx89spc32-ffmpeg-3.4.2-doc': No such file or directory
find: '/nix/store/fwwhr94chanc33b1a8rf94hlx89spc32-ffmpeg-3.4.2-doc': No such file or directory
find: '/nix/store/fwwhr94chanc33b1a8rf94hlx89spc32-ffmpeg-3.4.2-doc': No such file or directory
find: '/nix/store/fwwhr94chanc33b1a8rf94hlx89spc32-ffmpeg-3.4.2-doc': No such file or directory
Moving /nix/store/m6ad1ds233b9zdzgbznmfbzvsdhbsm19-ffmpeg-3.4.2/bin to /nix/store/690gr3h70fd1gvmjxp8hrykhrc6b7dzh-ffmpeg-3.4.2-bin/bin
rmdir: failed to remove '/nix/store/m6ad1ds233b9zdzgbznmfbzvsdhbsm19-ffmpeg-3.4.2': Directory not empty
Moving /nix/store/m6ad1ds233b9zdzgbznmfbzvsdhbsm19-ffmpeg-3.4.2/share/ffmpeg/examples to /nix/store/fwwhr94chanc33b1a8rf94hlx89spc32-ffmpeg-3.4.2-doc/share/ffmpeg/examples
rmdir: failed to remove '/nix/store/m6ad1ds233b9zdzgbznmfbzvsdhbsm19-ffmpeg-3.4.2/share/ffmpeg': Directory not empty
/nix/store/690gr3h70fd1gvmjxp8hrykhrc6b7dzh-ffmpeg-3.4.2-bin
```
