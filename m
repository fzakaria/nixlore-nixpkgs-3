From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: add missing include for gettimeofday, fix w/musl
Date: Sat, 31 Mar 2018 06:23:21 +0000
Message-ID: <38177.c377670087@nixpkgs.nixlore.dev>
In-Reply-To: <38177@nixpkgs.nixlore.dev>
References: <38177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38177#issuecomment-377670087
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38177&attempt_id=6af071fb-d8ed-4c91-b4c9-c96d8aa15e9c)

Attempted: sddm

Partial log (click to expand)
```
shrinking /nix/store/cmmw4qksbymqkx6776iq4jpk7jvbmb69-sddm-0.17.0/bin/sddm-greeter
shrinking /nix/store/cmmw4qksbymqkx6776iq4jpk7jvbmb69-sddm-0.17.0/libexec/sddm-helper
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cmmw4qksbymqkx6776iq4jpk7jvbmb69-sddm-0.17.0/lib  /nix/store/cmmw4qksbymqkx6776iq4jpk7jvbmb69-sddm-0.17.0/libexec  /nix/store/cmmw4qksbymqkx6776iq4jpk7jvbmb69-sddm-0.17.0/bin
patching script interpreter paths in /nix/store/cmmw4qksbymqkx6776iq4jpk7jvbmb69-sddm-0.17.0
/nix/store/cmmw4qksbymqkx6776iq4jpk7jvbmb69-sddm-0.17.0/share/sddm/scripts/Xsession: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/cmmw4qksbymqkx6776iq4jpk7jvbmb69-sddm-0.17.0/share/sddm/scripts/wayland-session: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/cmmw4qksbymqkx6776iq4jpk7jvbmb69-sddm-0.17.0...
postPatchMkspecs
postPatchMkspecs
```
