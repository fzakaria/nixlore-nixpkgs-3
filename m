From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.kubernetes: init at 5.0.0
Date: Mon, 26 Feb 2018 13:30:09 +0000
Message-ID: <35668.c368504160@nixpkgs.nixlore.dev>
In-Reply-To: <35668@nixpkgs.nixlore.dev>
References: <35668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35668#issuecomment-368504160
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35668&attempt_id=f76e9ddc-b5ee-42a8-a1bc-8d3e4fb68f67)

Partial log (click to expand)
```
kubernetes/config/dateutil_test.py ..                                    [  3%]
kubernetes/config/incluster_config_test.py ..........                    [ 21%]
kubernetes/config/kube_config_test.py .................................. [ 82%]
...                                                                      [ 87%]
kubernetes/stream/ws_client_test.py .                                    [ 89%]
kubernetes/watch/watch_test.py ......                                    [100%]

========================== 56 passed in 8.92 seconds ===========================
/nix/store/h290j7as3lbjd529p57yhm4nrirlz622-python2.7-kubernetes-5.0.0
/nix/store/pv1fvxcha2kh6iwnfx6rxs9llihdjdc1-python3.6-kubernetes-5.0.0
```
