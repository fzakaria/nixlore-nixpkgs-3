From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp2: 1.31.0 -> 1.32.0
Date: Tue, 22 May 2018 22:33:13 +0000
Message-ID: <40943.c391161800@nixpkgs.nixlore.dev>
In-Reply-To: <40943@nixpkgs.nixlore.dev>
References: <40943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40943#issuecomment-391161800
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40943&attempt_id=993186e0-dd01-4163-aec6-6505ba6efd1e)

Attempted: nghttp2

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/bzfh65bfsva72qp4lidw5km2l1kabb8d-nghttp2-1.32.0-dev/lib
patching script interpreter paths in /nix/store/bzfh65bfsva72qp4lidw5km2l1kabb8d-nghttp2-1.32.0-dev
checking for references to /build in /nix/store/bzfh65bfsva72qp4lidw5km2l1kabb8d-nghttp2-1.32.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/50pj21xzq8siwrl0pix9gihsanhzvzic-nghttp2-1.32.0-lib
shrinking /nix/store/50pj21xzq8siwrl0pix9gihsanhzvzic-nghttp2-1.32.0-lib/lib/libnghttp2.so.14.16.2
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/50pj21xzq8siwrl0pix9gihsanhzvzic-nghttp2-1.32.0-lib/lib
patching script interpreter paths in /nix/store/50pj21xzq8siwrl0pix9gihsanhzvzic-nghttp2-1.32.0-lib
checking for references to /build in /nix/store/50pj21xzq8siwrl0pix9gihsanhzvzic-nghttp2-1.32.0-lib...
/nix/store/dx2nw0nbvm9m68wjchcnaba2rfqblj27-nghttp2-1.32.0-bin
```
