From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] httperf: init at 0.9.1
Date: Sun, 29 Jul 2018 16:40:43 +0000
Message-ID: <44095.c408689774@nixpkgs.nixlore.dev>
In-Reply-To: <44095@nixpkgs.nixlore.dev>
References: <44095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44095#issuecomment-408689774
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44095&attempt_id=b26cee0d-d695-4543-9d81-de8f4baf0ec6)

Attempted: httperf

Partial log (click to expand)
```
copied 'src/httperf' -> '/nix/store/jdfcnjadnm55zjfsq0s3zk668f37xm6g-httperf-0.9.1/bin/httperf'
removed 'src/httperf'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jdfcnjadnm55zjfsq0s3zk668f37xm6g-httperf-0.9.1
shrinking /nix/store/jdfcnjadnm55zjfsq0s3zk668f37xm6g-httperf-0.9.1/bin/httperf
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jdfcnjadnm55zjfsq0s3zk668f37xm6g-httperf-0.9.1/bin
patching script interpreter paths in /nix/store/jdfcnjadnm55zjfsq0s3zk668f37xm6g-httperf-0.9.1
checking for references to /build in /nix/store/jdfcnjadnm55zjfsq0s3zk668f37xm6g-httperf-0.9.1...
/nix/store/jdfcnjadnm55zjfsq0s3zk668f37xm6g-httperf-0.9.1
```
