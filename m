From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helmfile: init at 0.16.0
Date: Tue, 22 May 2018 16:36:47 +0000
Message-ID: <40814.c391057855@nixpkgs.nixlore.dev>
In-Reply-To: <40814@nixpkgs.nixlore.dev>
References: <40814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40814#issuecomment-391057855
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40814&attempt_id=7ae44060-e336-4bd6-b5fc-34340071aed9)

Attempted: helmfile

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wb85zlzvm3fq0jmsbky2j9j4gsgm25bp-helmfile-0.16.0-bin/bin
patching script interpreter paths in /nix/store/wb85zlzvm3fq0jmsbky2j9j4gsgm25bp-helmfile-0.16.0-bin
checking for references to /build in /nix/store/wb85zlzvm3fq0jmsbky2j9j4gsgm25bp-helmfile-0.16.0-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/f9fbr90bb7qhqki7rgswi2999xzkk1ky-helmfile-0.16.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/f9fbr90bb7qhqki7rgswi2999xzkk1ky-helmfile-0.16.0
/nix/store/f9fbr90bb7qhqki7rgswi2999xzkk1ky-helmfile-0.16.0/share/go/src/github.com/roboll/helmfile/test/integration/run.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/f9fbr90bb7qhqki7rgswi2999xzkk1ky-helmfile-0.16.0...
/nix/store/wb85zlzvm3fq0jmsbky2j9j4gsgm25bp-helmfile-0.16.0-bin
```
