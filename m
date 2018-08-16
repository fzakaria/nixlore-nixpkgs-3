From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Darwin caffe
Date: Thu, 16 Aug 2018 02:54:00 +0000
Message-ID: <44616.c413407972@nixpkgs.nixlore.dev>
In-Reply-To: <44616@nixpkgs.nixlore.dev>
References: <44616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44616#issuecomment-413407972
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44616&attempt_id=852c5e25-1823-4204-b5cc-5c29599273ef)

Attempted: caffe

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/52swmj4fc67xi598qlaimlrfq1b4k1y0-caffe-1.0-bin/bin
patching script interpreter paths in /nix/store/52swmj4fc67xi598qlaimlrfq1b4k1y0-caffe-1.0-bin
checking for references to /build in /nix/store/52swmj4fc67xi598qlaimlrfq1b4k1y0-caffe-1.0-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/z4jkzisnjv9lgi2rd5va9l6v38wmm7an-caffe-1.0
shrinking /nix/store/z4jkzisnjv9lgi2rd5va9l6v38wmm7an-caffe-1.0/lib/libcaffe.so.1.0.0
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z4jkzisnjv9lgi2rd5va9l6v38wmm7an-caffe-1.0/lib
patching script interpreter paths in /nix/store/z4jkzisnjv9lgi2rd5va9l6v38wmm7an-caffe-1.0
checking for references to /build in /nix/store/z4jkzisnjv9lgi2rd5va9l6v38wmm7an-caffe-1.0...
/nix/store/52swmj4fc67xi598qlaimlrfq1b4k1y0-caffe-1.0-bin
```
