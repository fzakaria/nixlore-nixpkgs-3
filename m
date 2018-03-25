From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: 5.48 -> 5.49
Date: Sun, 25 Mar 2018 19:21:32 +0000
Message-ID: <37783.c375995974@nixpkgs.nixlore.dev>
In-Reply-To: <37783@nixpkgs.nixlore.dev>
References: <37783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37783#issuecomment-375995974
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37783&attempt_id=f858bc27-fbfc-47f3-a297-be42bdb02170)

Attempted: bluez

Partial log (click to expand)
```
/nix/store/jixl8f9v8l8pqkdkwv69hjqddb73bg5a-bluez-5.49-test/test/.list-devices-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/bin/python"
/nix/store/jixl8f9v8l8pqkdkwv69hjqddb73bg5a-bluez-5.49-test/test/.test-sap-server-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/bin/python"
/nix/store/jixl8f9v8l8pqkdkwv69hjqddb73bg5a-bluez-5.49-test/test/.simple-agent-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/bin/python"
/nix/store/jixl8f9v8l8pqkdkwv69hjqddb73bg5a-bluez-5.49-test/test/.simple-endpoint-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/bin/python"
/nix/store/jixl8f9v8l8pqkdkwv69hjqddb73bg5a-bluez-5.49-test/test/.test-hfp-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/bin/python"
/nix/store/jixl8f9v8l8pqkdkwv69hjqddb73bg5a-bluez-5.49-test/test/.test-network-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/bin/python"
/nix/store/jixl8f9v8l8pqkdkwv69hjqddb73bg5a-bluez-5.49-test/test/.opp-client-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/bin/python"
/nix/store/jixl8f9v8l8pqkdkwv69hjqddb73bg5a-bluez-5.49-test/test/.simple-player-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/bin/python"
checking for references to /build in /nix/store/jixl8f9v8l8pqkdkwv69hjqddb73bg5a-bluez-5.49-test...
/nix/store/ywpk6qhgzkbx5m3sxpm5samxlq92hb14-bluez-5.49
```
