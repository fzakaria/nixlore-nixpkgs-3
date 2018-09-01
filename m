From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: 5.48 -> 5.50
Date: Sat, 01 Sep 2018 12:44:52 +0000
Message-ID: <45901.c417857256@nixpkgs.nixlore.dev>
In-Reply-To: <45901@nixpkgs.nixlore.dev>
References: <45901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45901#issuecomment-417857256
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45901&attempt_id=a6f13c1c-31c0-440e-a69f-bd977b492774)

Attempted: bluez

Partial log (click to expand)
```
/nix/store/qjs3r9z1a80v8v0rgq28dc962p9446wf-bluez-5.50-test/test/.list-devices-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/xy90bg50sp8ngd0vm8j2mw3knkj8i81s-python-2.7.15/bin/python"
/nix/store/qjs3r9z1a80v8v0rgq28dc962p9446wf-bluez-5.50-test/test/.test-sap-server-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/xy90bg50sp8ngd0vm8j2mw3knkj8i81s-python-2.7.15/bin/python"
/nix/store/qjs3r9z1a80v8v0rgq28dc962p9446wf-bluez-5.50-test/test/.simple-agent-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/xy90bg50sp8ngd0vm8j2mw3knkj8i81s-python-2.7.15/bin/python"
/nix/store/qjs3r9z1a80v8v0rgq28dc962p9446wf-bluez-5.50-test/test/.simple-endpoint-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/xy90bg50sp8ngd0vm8j2mw3knkj8i81s-python-2.7.15/bin/python"
/nix/store/qjs3r9z1a80v8v0rgq28dc962p9446wf-bluez-5.50-test/test/.test-hfp-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/xy90bg50sp8ngd0vm8j2mw3knkj8i81s-python-2.7.15/bin/python"
/nix/store/qjs3r9z1a80v8v0rgq28dc962p9446wf-bluez-5.50-test/test/.test-network-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/xy90bg50sp8ngd0vm8j2mw3knkj8i81s-python-2.7.15/bin/python"
/nix/store/qjs3r9z1a80v8v0rgq28dc962p9446wf-bluez-5.50-test/test/.opp-client-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/xy90bg50sp8ngd0vm8j2mw3knkj8i81s-python-2.7.15/bin/python"
/nix/store/qjs3r9z1a80v8v0rgq28dc962p9446wf-bluez-5.50-test/test/.simple-player-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/xy90bg50sp8ngd0vm8j2mw3knkj8i81s-python-2.7.15/bin/python"
checking for references to /build in /nix/store/qjs3r9z1a80v8v0rgq28dc962p9446wf-bluez-5.50-test...
/nix/store/b3qj5ya4jnzr6pq23277cmy48rq0ibjm-bluez-5.50
```
