From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vivaldi: 1.15.1147.42-1 -> 1.15.1147.64-1
Date: Mon, 17 Sep 2018 13:42:00 +0000
Message-ID: <46758.c422021075@nixpkgs.nixlore.dev>
In-Reply-To: <46758@nixpkgs.nixlore.dev>
References: <46758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46758#issuecomment-422021075
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46758&attempt_id=cb7cb4fb-011a-4403-abcd-9d6a8c19baa6)

Attempted: vivaldi-ffmpeg-codecs

Partial log (click to expand)
```
[610/610] python "../../build/toolchain/gcc_solink_wrapper.py" --readelf="readelf" --nm="nm" --sofile="./libffmpeg.so" --tocfile="./libffmpeg.so.TOC" --output="./libffmpeg.so"  -- g++ -shared -Wl,-Bsymbolic -L gen/third_party/ffmpeg -fPIC -Wl,-z,noexecstack -Wl,-z,now -Wl,-z,relro -Wl,-z,defs -Wl,--as-needed -m64 -Wl,-O2 -Wl,--gc-sections -rdynamic -o "./libffmpeg.so" -Wl,-soname="libffmpeg.so" @"./libffmpeg.so.rsp"
glibPreInstallPhase
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9mzccphgxs734lqvv1krkfhp58cjbwf6-vivaldi-ffmpeg-codecs-69.0.3497.73
shrinking /nix/store/9mzccphgxs734lqvv1krkfhp58cjbwf6-vivaldi-ffmpeg-codecs-69.0.3497.73/lib/libffmpeg.so
patching script interpreter paths in /nix/store/9mzccphgxs734lqvv1krkfhp58cjbwf6-vivaldi-ffmpeg-codecs-69.0.3497.73
checking for references to /build in /nix/store/9mzccphgxs734lqvv1krkfhp58cjbwf6-vivaldi-ffmpeg-codecs-69.0.3497.73...
/nix/store/9mzccphgxs734lqvv1krkfhp58cjbwf6-vivaldi-ffmpeg-codecs-69.0.3497.73
```
