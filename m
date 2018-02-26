From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.kubernetes: init at 5.0.0
Date: Mon, 26 Feb 2018 14:29:18 +0000
Message-ID: <35668.c368520616@nixpkgs.nixlore.dev>
In-Reply-To: <35668@nixpkgs.nixlore.dev>
References: <35668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35668#issuecomment-368520616
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35668&attempt_id=4f9154c7-d354-45f6-bc5e-02083256a774)

Partial log (click to expand)
```

kubernetes/config/dateutil_test.py ..                                    [  3%]
kubernetes/config/incluster_config_test.py ..........                    [ 21%]
kubernetes/config/kube_config_test.py .................................. [ 82%]
...                                                                      [ 87%]
kubernetes/stream/ws_client_test.py .                                    [ 89%]
kubernetes/watch/watch_test.py ......                                    [100%]

========================== 56 passed in 2.82 seconds ===========================
error: build of ‘/nix/store/3m9aly80v2zn6yvzyfcky7rv5pqhkkm3-python2.7-kubernetes-5.0.0.drv’ failed
```
