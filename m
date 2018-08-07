From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Darwin caffe
Date: Tue, 07 Aug 2018 15:41:55 +0000
Message-ID: <44616.c411102685@nixpkgs.nixlore.dev>
In-Reply-To: <44616@nixpkgs.nixlore.dev>
References: <44616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44616#issuecomment-411102685
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44616&attempt_id=607415b0-0db6-461f-b0ec-edc5b17be303)

Attempted: caffe

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/ksaqp5yvqp0ybabwza5lsriab0lkzzvq-caffe-1.0-bin/bin
patching script interpreter paths in /nix/store/ksaqp5yvqp0ybabwza5lsriab0lkzzvq-caffe-1.0-bin
checking for references to /build in /nix/store/ksaqp5yvqp0ybabwza5lsriab0lkzzvq-caffe-1.0-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/wqcv7n03dk15gzvqk5ghj7229ac283i1-caffe-1.0
shrinking /nix/store/wqcv7n03dk15gzvqk5ghj7229ac283i1-caffe-1.0/lib/libcaffe.so.1.0.0
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wqcv7n03dk15gzvqk5ghj7229ac283i1-caffe-1.0/lib
patching script interpreter paths in /nix/store/wqcv7n03dk15gzvqk5ghj7229ac283i1-caffe-1.0
checking for references to /build in /nix/store/wqcv7n03dk15gzvqk5ghj7229ac283i1-caffe-1.0...
/nix/store/ksaqp5yvqp0ybabwza5lsriab0lkzzvq-caffe-1.0-bin
```
