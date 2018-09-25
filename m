From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: 0.23.13 -> 0.23.14
Date: Tue, 25 Sep 2018 09:44:36 +0000
Message-ID: <46220.c424276269@nixpkgs.nixlore.dev>
In-Reply-To: <46220@nixpkgs.nixlore.dev>
References: <46220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46220#issuecomment-424276269
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46220&attempt_id=ec92f25e-b2ef-43ed-9d47-b7cefc60cda7)

Attempted: gnutls

Partial log (click to expand)
```
cannot build derivation '/nix/store/cw41h0kq9ya92yc87vgmwrw2vbm7yhr8-p11-kit-0.23.14.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/4pzn1japz4gsv4kp6kkf4kikkjilbqmy-bootstrap_cmds-dev-tools-7.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/q7mprd7i77jsb5ykmj1wgrwypkjrmvk7-xnu-osx-10.11.6.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/sba962mpcr09yqfjlv2sixycs37npww6-IOKit-osx-10.11.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/pyqpccg86vgvbmdwpmgxm0sylcv5biim-configd-osx-10.8.5.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/bc4alj2nk4sax5vh1cbkw9bbb3mhrx9j-python-2.7.15.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/hl328lvlrc6hv2k0qgnyrs21fh6c5sna-libxml2-2.9.8.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/rsk9rvianaw9ln3whnaxbp0z5kv7f763-autogen-5.18.12.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/cg64z3na4z5xwz3hv84pi76sg9svkb1b-gnutls-3.5.10.drv': 18 dependencies couldn't be built
error: build of '/nix/store/cg64z3na4z5xwz3hv84pi76sg9svkb1b-gnutls-3.5.10.drv' failed
```
