From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: pin voluptuous version
Date: Mon, 19 Feb 2018 12:37:39 +0000
Message-ID: <35174.c366681394@nixpkgs.nixlore.dev>
In-Reply-To: <35174@nixpkgs.nixlore.dev>
References: <35174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35174#issuecomment-366681394
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35174&attempt_id=f68a8b91-37db-4902-9820-efca41d1c1ba)

Partial log (click to expand)
```
running=/nix/store/wycb0gaw85205vff7csx4hy52vz4qxn8-python3-3.6.4/bin/python3.6m -m subunit.run discover requests_mock  --load-list /tmp/nix-build-python3.6-requests-mock-1.3.0.drv-0/tmp3t28w52p
running=/nix/store/wycb0gaw85205vff7csx4hy52vz4qxn8-python3-3.6.4/bin/python3.6m -m subunit.run discover requests_mock  --load-list /tmp/nix-build-python3.6-requests-mock-1.3.0.drv-0/tmpldlys8k8
running=/nix/store/wycb0gaw85205vff7csx4hy52vz4qxn8-python3-3.6.4/bin/python3.6m -m subunit.run discover requests_mock  --load-list /tmp/nix-build-python3.6-requests-mock-1.3.0.drv-0/tmpa4egxhaz
running=/nix/store/wycb0gaw85205vff7csx4hy52vz4qxn8-python3-3.6.4/bin/python3.6m -m subunit.run discover requests_mock  --load-list /tmp/nix-build-python3.6-requests-mock-1.3.0.drv-0/tmp3bu79e54
running=/nix/store/wycb0gaw85205vff7csx4hy52vz4qxn8-python3-3.6.4/bin/python3.6m -m subunit.run discover requests_mock  --load-list /tmp/nix-build-python3.6-requests-mock-1.3.0.drv-0/tmp3p59pwlm
running=/nix/store/wycb0gaw85205vff7csx4hy52vz4qxn8-python3-3.6.4/bin/python3.6m -m subunit.run discover requests_mock  --load-list /tmp/nix-build-python3.6-requests-mock-1.3.0.drv-0/tmp3btn9ycd
Ran 114 tests in 0.123s
PASSED (id=0)
cannot build derivation ‘/nix/store/yd0vad2s16yl8sdx3vnkw8wv8wf929pf-homeassistant-0.63.3.drv’: 3 dependencies couldn't be built
error: build of ‘/nix/store/yd0vad2s16yl8sdx3vnkw8wv8wf929pf-homeassistant-0.63.3.drv’ failed
```
