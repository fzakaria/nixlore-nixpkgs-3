From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex-media-player: init at 2.14.1
Date: Sat, 04 Aug 2018 20:51:10 +0000
Message-ID: <43839.c410476831@nixpkgs.nixlore.dev>
In-Reply-To: <43839@nixpkgs.nixlore.dev>
References: <43839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43839#issuecomment-410476831
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43839&attempt_id=ac10bf13-d34b-4653-b5a4-d79d794ff97a)

Attempted: plex-media-player

Partial log (click to expand)
```
./media/tools/layout_tests/layouttest_analyzer_helpers_unittest.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/x808ih1lb5bkzk4w1wj054hpa0xyx4cj-python-2.7.15/bin/python"
./media/tools/constrained_network_server/cns.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/x808ih1lb5bkzk4w1wj054hpa0xyx4cj-python-2.7.15/bin/python"
./media/tools/constrained_network_server/cn.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/x808ih1lb5bkzk4w1wj054hpa0xyx4cj-python-2.7.15/bin/python"
./media/tools/constrained_network_server/traffic_control_unittest.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/x808ih1lb5bkzk4w1wj054hpa0xyx4cj-python-2.7.15/bin/python"
./media/tools/constrained_network_server/cns_test.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/x808ih1lb5bkzk4w1wj054hpa0xyx4cj-python-2.7.15/bin/python"
./media/tools/constrained_network_server/traffic_control_test.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/x808ih1lb5bkzk4w1wj054hpa0xyx4cj-python-2.7.15/bin/python"
substitute(): ERROR: file 'mkspecs/features/platform.prf' does not exist
builder for '/nix/store/wz71zr4zmxxcl2h4rg4b9qfx6i59jn9h-qtwebengine-5.9.3.drv' failed with exit code 1
cannot build derivation '/nix/store/9ahafzfbc4cpi5skh6k1s2c41j4mqbfw-plex-media-player-2.14.1.880.drv': 1 dependencies couldn't be built
error: build of '/nix/store/9ahafzfbc4cpi5skh6k1s2c41j4mqbfw-plex-media-player-2.14.1.880.drv' failed
```
