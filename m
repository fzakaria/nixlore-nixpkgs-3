From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensm: 3.3.20 -> 3.3.21
Date: Mon, 08 Oct 2018 19:33:26 +0000
Message-ID: <47732.c427953368@nixpkgs.nixlore.dev>
In-Reply-To: <47732@nixpkgs.nixlore.dev>
References: <47732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47732#issuecomment-427953368
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47732&attempt_id=ea54320b-7f8c-4323-bf9d-909eb020d838)

Attempted: opensm

Partial log (click to expand)
```
copying path '/nix/store/6xyhmj341yd2182977g9j17jr5nhfg4j-rdma-core-20' from 'https://cache.nixos.org'...
building '/nix/store/7667vpk28h7lakp9lrdhw4q26s8mvb6p-opensm-3.3.21.drv'...
unpacking sources
unpacking source archive /nix/store/108rk5hb9w44rrmb0aizn1fmylg3a4b1-source
source root is source
patching sources
configuring
/nix/store/2hjlb5wim3ghl2p1r65bb49y06ckd3g1-stdenv-linux/setup: ./autogen.sh: /bin/bash: bad interpreter: No such file or directory
builder for '/nix/store/7667vpk28h7lakp9lrdhw4q26s8mvb6p-opensm-3.3.21.drv' failed with exit code 126
error: build of '/nix/store/7667vpk28h7lakp9lrdhw4q26s8mvb6p-opensm-3.3.21.drv' failed
```
