From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: 5.48 -> 5.49
Date: Wed, 28 Mar 2018 17:32:21 +0000
Message-ID: <38011.c376970383@nixpkgs.nixlore.dev>
In-Reply-To: <38011@nixpkgs.nixlore.dev>
References: <38011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38011#issuecomment-376970383
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38011&attempt_id=69f42b6f-6fa8-4cc7-a262-cb9d58934d41)

Attempted: bluez

Partial log (click to expand)
```
/nix/store/01qwk3dcnx7pfsjnjrsdq92iigisqmvc-bluez-5.49-test/test/.test-network-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python"
/nix/store/01qwk3dcnx7pfsjnjrsdq92iigisqmvc-bluez-5.49-test/test/.example-advertisement-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python"
/nix/store/01qwk3dcnx7pfsjnjrsdq92iigisqmvc-bluez-5.49-test/test/.monitor-bluetooth-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python"
/nix/store/01qwk3dcnx7pfsjnjrsdq92iigisqmvc-bluez-5.49-test/test/.simple-player-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python"
/nix/store/01qwk3dcnx7pfsjnjrsdq92iigisqmvc-bluez-5.49-test/test/.test-adapter-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python"
/nix/store/01qwk3dcnx7pfsjnjrsdq92iigisqmvc-bluez-5.49-test/test/.test-nap-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python"
/nix/store/01qwk3dcnx7pfsjnjrsdq92iigisqmvc-bluez-5.49-test/test/.opp-client-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python"
/nix/store/01qwk3dcnx7pfsjnjrsdq92iigisqmvc-bluez-5.49-test/test/.test-discovery-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python"
checking for references to /tmp/nix-build-bluez-5.49.drv-0 in /nix/store/01qwk3dcnx7pfsjnjrsdq92iigisqmvc-bluez-5.49-test...
/nix/store/il6jjsm4s96wn87y7jalbsasnh70f2gx-bluez-5.49
```
