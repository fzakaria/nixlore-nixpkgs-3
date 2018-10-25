From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vivaldi: 2.0.1309.29-2 -> 2.1.1337.36-1; vivaldi-ffmpeg-codecs: 69.0.3497.73 -> 70.0.3538.77
Date: Thu, 25 Oct 2018 21:52:06 +0000
Message-ID: <49123.c433218237@nixpkgs.nixlore.dev>
In-Reply-To: <49123@nixpkgs.nixlore.dev>
References: <49123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49123#issuecomment-433218237
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49123&attempt_id=bab95a68-7454-44c9-afd8-9f72339bc748)

Attempted: vivaldi-ffmpeg-codecs

The following builds were skipped because they don't evaluate on x86_64-linux: vivaldi

Partial log (click to expand)
```
[613/613] python "../../build/toolchain/gcc_solink_wrapper.py" --readelf="readelf" --nm="nm" --sofile="./libffmpeg.so" --tocfile="./libffmpeg.so.TOC" --output="./libffmpeg.so" -- g++ -shared -Wl,-Bsymbolic -L gen/third_party/ffmpeg -fPIC -Wl,-z,noexecstack -Wl,-z,now -Wl,-z,relro -Wl,-z,defs -Wl,--as-needed -m64 -Wl,-O2 -Wl,--gc-sections -rdynamic -o "./libffmpeg.so" -Wl,-soname="libffmpeg.so" @"./libffmpeg.so.rsp"
glibPreInstallPhase
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/my46nnpf2a2zmphkg5nm85fi677w2x9k-vivaldi-ffmpeg-codecs-70.0.3538.77
shrinking /nix/store/my46nnpf2a2zmphkg5nm85fi677w2x9k-vivaldi-ffmpeg-codecs-70.0.3538.77/lib/libffmpeg.so
patching script interpreter paths in /nix/store/my46nnpf2a2zmphkg5nm85fi677w2x9k-vivaldi-ffmpeg-codecs-70.0.3538.77
checking for references to /build in /nix/store/my46nnpf2a2zmphkg5nm85fi677w2x9k-vivaldi-ffmpeg-codecs-70.0.3538.77...
/nix/store/my46nnpf2a2zmphkg5nm85fi677w2x9k-vivaldi-ffmpeg-codecs-70.0.3538.77
```
