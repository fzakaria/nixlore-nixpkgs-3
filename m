From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] particl-core: 0.16.0.4 -> 0.16.0.5
Date: Thu, 10 May 2018 16:19:33 +0000
Message-ID: <40285.c388104753@nixpkgs.nixlore.dev>
In-Reply-To: <40285@nixpkgs.nixlore.dev>
References: <40285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40285#issuecomment-388104753
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40285&attempt_id=6079df43-7fd7-47b0-be0c-cc47a7aed876)

Attempted: particl-core

Partial log (click to expand)
```
  CXX      zmq/libparticl_zmq_a-zmqabstractnotifier.o
  CXX      zmq/libparticl_zmq_a-zmqnotificationinterface.o
  CXX      zmq/libparticl_zmq_a-zmqpublishnotifier.o
  AR       libparticl_zmq.a
  CXX      libparticl_consensus_a-arith_uint256.o
  CXX      consensus/libparticl_consensus_a-merkle.o
  CXX      libparticl_consensus_a-hash.o
  CXX      primitives/libparticl_consensus_a-block.o
building of '/nix/store/06w83lrj5dv26dc0kfahl8a18l2w17wk-particl-core-0.16.0.5.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/06w83lrj5dv26dc0kfahl8a18l2w17wk-particl-core-0.16.0.5.drv' failed
```
