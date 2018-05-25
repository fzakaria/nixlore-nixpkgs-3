From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memo: 0.2 -> 0.4
Date: Fri, 25 May 2018 12:20:13 +0000
Message-ID: <40697.c392038115@nixpkgs.nixlore.dev>
In-Reply-To: <40697@nixpkgs.nixlore.dev>
References: <40697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40697#issuecomment-392038115
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40697&attempt_id=38d5edfb-d29f-46f9-b11e-88f9bccee034)

Attempted: memo

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s6lgpa390an8kjwn1bvi9fsynfqmy4ya-memo-0.4
gzipping man pages under /nix/store/s6lgpa390an8kjwn1bvi9fsynfqmy4ya-memo-0.4/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s6lgpa390an8kjwn1bvi9fsynfqmy4ya-memo-0.4/bin
patching script interpreter paths in /nix/store/s6lgpa390an8kjwn1bvi9fsynfqmy4ya-memo-0.4
/nix/store/s6lgpa390an8kjwn1bvi9fsynfqmy4ya-memo-0.4/bin/memo: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/s6lgpa390an8kjwn1bvi9fsynfqmy4ya-memo-0.4...
/nix/store/s6lgpa390an8kjwn1bvi9fsynfqmy4ya-memo-0.4
```
