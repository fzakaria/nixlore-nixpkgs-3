From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxpaint: init at 0.9.22
Date: Mon, 30 Apr 2018 20:00:18 +0000
Message-ID: <39432.c385511432@nixpkgs.nixlore.dev>
In-Reply-To: <39432@nixpkgs.nixlore.dev>
References: <39432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39432#issuecomment-385511432
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39432&attempt_id=0b2f9343-7468-4b98-bab6-8e15a820aa0a)

Attempted: tuxpaint

Partial log (click to expand)
```
shrinking /nix/store/yq8hwnzhbpf67jk62qyzac6chjyawmvl-tuxpaint-0.9.22/lib/tuxpaint/plugins/rails.so
gzipping man pages under /nix/store/yq8hwnzhbpf67jk62qyzac6chjyawmvl-tuxpaint-0.9.22/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yq8hwnzhbpf67jk62qyzac6chjyawmvl-tuxpaint-0.9.22/lib  /nix/store/yq8hwnzhbpf67jk62qyzac6chjyawmvl-tuxpaint-0.9.22/bin
patching script interpreter paths in /nix/store/yq8hwnzhbpf67jk62qyzac6chjyawmvl-tuxpaint-0.9.22
/nix/store/yq8hwnzhbpf67jk62qyzac6chjyawmvl-tuxpaint-0.9.22/share/tuxpaint/fonts/locale/zh_tw_docs/do_it.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/yq8hwnzhbpf67jk62qyzac6chjyawmvl-tuxpaint-0.9.22/bin/tp-magic-config: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/yq8hwnzhbpf67jk62qyzac6chjyawmvl-tuxpaint-0.9.22/bin/tuxpaint-import: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/yq8hwnzhbpf67jk62qyzac6chjyawmvl-tuxpaint-0.9.22...
/nix/store/yq8hwnzhbpf67jk62qyzac6chjyawmvl-tuxpaint-0.9.22
```
