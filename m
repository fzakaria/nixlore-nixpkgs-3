From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] particl-qt: init at 0.18.1.4
Date: Wed, 31 Oct 2018 11:19:37 +0000
Message-ID: <46760.c434650109@nixpkgs.nixlore.dev>
In-Reply-To: <46760@nixpkgs.nixlore.dev>
References: <46760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46760#issuecomment-434650109
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46760&attempt_id=1a0e6839-bf86-4ccd-99f8-257e4c767399)

Attempted: particl-qt

Partial log (click to expand)
```
shrinking /nix/store/8xllx8wk7ybas2xzc1yivzn9sgc8s3hj-particl-qt-0.17.0.2/bin/particl-tx
shrinking /nix/store/8xllx8wk7ybas2xzc1yivzn9sgc8s3hj-particl-qt-0.17.0.2/bin/test_particl-qt
shrinking /nix/store/8xllx8wk7ybas2xzc1yivzn9sgc8s3hj-particl-qt-0.17.0.2/lib/libparticlconsensus.so.0.0.0
gzipping man pages under /nix/store/8xllx8wk7ybas2xzc1yivzn9sgc8s3hj-particl-qt-0.17.0.2/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8xllx8wk7ybas2xzc1yivzn9sgc8s3hj-particl-qt-0.17.0.2/lib  /nix/store/8xllx8wk7ybas2xzc1yivzn9sgc8s3hj-particl-qt-0.17.0.2/bin
patching script interpreter paths in /nix/store/8xllx8wk7ybas2xzc1yivzn9sgc8s3hj-particl-qt-0.17.0.2
checking for references to /build in /nix/store/8xllx8wk7ybas2xzc1yivzn9sgc8s3hj-particl-qt-0.17.0.2...
postPatchMkspecs
/nix/store/8xllx8wk7ybas2xzc1yivzn9sgc8s3hj-particl-qt-0.17.0.2
```
