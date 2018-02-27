From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlmmj: 1.2.19.0 -> 1.3.0
Date: Tue, 27 Feb 2018 16:31:17 +0000
Message-ID: <35858.c368938915@nixpkgs.nixlore.dev>
In-Reply-To: <35858@nixpkgs.nixlore.dev>
References: <35858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35858#issuecomment-368938915
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35858&attempt_id=67412f0f-15c6-4553-a0f0-41f8a8e52057)

Partial log (click to expand)
```
shrinking /nix/store/9bqa2511ya49wqivwwzl07pcrbnpvs2q-mlmmj-1.3.0/bin/mlmmj-process
shrinking /nix/store/9bqa2511ya49wqivwwzl07pcrbnpvs2q-mlmmj-1.3.0/bin/mlmmj-receive
shrinking /nix/store/9bqa2511ya49wqivwwzl07pcrbnpvs2q-mlmmj-1.3.0/bin/mlmmj-send
gzipping man pages under /nix/store/9bqa2511ya49wqivwwzl07pcrbnpvs2q-mlmmj-1.3.0/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9bqa2511ya49wqivwwzl07pcrbnpvs2q-mlmmj-1.3.0/bin
patching script interpreter paths in /nix/store/9bqa2511ya49wqivwwzl07pcrbnpvs2q-mlmmj-1.3.0
/nix/store/9bqa2511ya49wqivwwzl07pcrbnpvs2q-mlmmj-1.3.0/bin/mlmmj-make-ml: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/9bqa2511ya49wqivwwzl07pcrbnpvs2q-mlmmj-1.3.0...
/nix/store/9bqa2511ya49wqivwwzl07pcrbnpvs2q-mlmmj-1.3.0
```
