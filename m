From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: pin voluptuous version
Date: Mon, 19 Feb 2018 13:35:31 +0000
Message-ID: <35174.c366694713@nixpkgs.nixlore.dev>
In-Reply-To: <35174@nixpkgs.nixlore.dev>
References: <35174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35174#issuecomment-366694713
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35174&attempt_id=cddc0ad1-daf8-4117-a671-b94a0e82d67c)

Partial log (click to expand)
```
running=/nix/store/pahl1lzrb4sh7afqcwwdzxjri0rrkhxv-python3-3.6.4/bin/python3.6m -m subunit.run discover requests_mock  --load-list /build/tmp8r_2736i
running=/nix/store/pahl1lzrb4sh7afqcwwdzxjri0rrkhxv-python3-3.6.4/bin/python3.6m -m subunit.run discover requests_mock  --load-list /build/tmpoj4kwxr_
running=/nix/store/pahl1lzrb4sh7afqcwwdzxjri0rrkhxv-python3-3.6.4/bin/python3.6m -m subunit.run discover requests_mock  --load-list /build/tmpzrdl0u_j
running=/nix/store/pahl1lzrb4sh7afqcwwdzxjri0rrkhxv-python3-3.6.4/bin/python3.6m -m subunit.run discover requests_mock  --load-list /build/tmppqatgcxz
running=/nix/store/pahl1lzrb4sh7afqcwwdzxjri0rrkhxv-python3-3.6.4/bin/python3.6m -m subunit.run discover requests_mock  --load-list /build/tmpytu0mmlz
running=/nix/store/pahl1lzrb4sh7afqcwwdzxjri0rrkhxv-python3-3.6.4/bin/python3.6m -m subunit.run discover requests_mock  --load-list /build/tmpw0_6hyic
Ran 114 tests in 6.766s
PASSED (id=0)
cannot build derivation '/nix/store/xilbr5gng11r8503w5cz1ivnys8va1nx-homeassistant-0.63.3.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/xilbr5gng11r8503w5cz1ivnys8va1nx-homeassistant-0.63.3.drv' failed
```
