From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.kubernetes: init at 5.0.0
Date: Mon, 26 Feb 2018 14:29:42 +0000
Message-ID: <35668.c368520752@nixpkgs.nixlore.dev>
In-Reply-To: <35668@nixpkgs.nixlore.dev>
References: <35668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35668#issuecomment-368520752
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35668&attempt_id=35be11f2-f305-487d-82f0-a34f2a047a06)

Partial log (click to expand)
```

kubernetes/config/dateutil_test.py ..                                    [  3%]
kubernetes/config/incluster_config_test.py ..........                    [ 21%]
kubernetes/config/kube_config_test.py .................................. [ 82%]
...                                                                      [ 87%]
kubernetes/stream/ws_client_test.py .                                    [ 89%]
kubernetes/watch/watch_test.py ......                                    [100%]

========================== 56 passed in 8.70 seconds ===========================
[31;1merror:[0m build of '/nix/store/sm3lhz77jvyishylyvlg0zq6g080ghk2-python2.7-kubernetes-5.0.0.drv' failed
```
