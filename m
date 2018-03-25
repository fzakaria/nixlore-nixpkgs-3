From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: 5.48 -> 5.49
Date: Sun, 25 Mar 2018 19:10:14 +0000
Message-ID: <37783.c375995183@nixpkgs.nixlore.dev>
In-Reply-To: <37783@nixpkgs.nixlore.dev>
References: <37783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37783#issuecomment-375995183
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37783&attempt_id=220ff556-96f2-435a-9152-340530b9c4f8)

Attempted: bluez

Partial log (click to expand)
```
/nix/store/6p72nh0qcdhxcvgj5icjg0qsj942i0rg-bluez-5.49-test/test/.list-devices-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/7phlwa2vs0vlxr2w9gvyr3bhl2a032ii-python-2.7.14/bin/python"
/nix/store/6p72nh0qcdhxcvgj5icjg0qsj942i0rg-bluez-5.49-test/test/.test-sap-server-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/7phlwa2vs0vlxr2w9gvyr3bhl2a032ii-python-2.7.14/bin/python"
/nix/store/6p72nh0qcdhxcvgj5icjg0qsj942i0rg-bluez-5.49-test/test/.simple-agent-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/7phlwa2vs0vlxr2w9gvyr3bhl2a032ii-python-2.7.14/bin/python"
/nix/store/6p72nh0qcdhxcvgj5icjg0qsj942i0rg-bluez-5.49-test/test/.simple-endpoint-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/7phlwa2vs0vlxr2w9gvyr3bhl2a032ii-python-2.7.14/bin/python"
/nix/store/6p72nh0qcdhxcvgj5icjg0qsj942i0rg-bluez-5.49-test/test/.test-hfp-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/7phlwa2vs0vlxr2w9gvyr3bhl2a032ii-python-2.7.14/bin/python"
/nix/store/6p72nh0qcdhxcvgj5icjg0qsj942i0rg-bluez-5.49-test/test/.test-network-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/7phlwa2vs0vlxr2w9gvyr3bhl2a032ii-python-2.7.14/bin/python"
/nix/store/6p72nh0qcdhxcvgj5icjg0qsj942i0rg-bluez-5.49-test/test/.opp-client-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/7phlwa2vs0vlxr2w9gvyr3bhl2a032ii-python-2.7.14/bin/python"
/nix/store/6p72nh0qcdhxcvgj5icjg0qsj942i0rg-bluez-5.49-test/test/.simple-player-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/7phlwa2vs0vlxr2w9gvyr3bhl2a032ii-python-2.7.14/bin/python"
checking for references to /build in /nix/store/6p72nh0qcdhxcvgj5icjg0qsj942i0rg-bluez-5.49-test...
/nix/store/d70pby6iy8cg3vlwykak38hn26mwsidj-bluez-5.49
```
