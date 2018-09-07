From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.kuberentes: refactor
Date: Fri, 07 Sep 2018 06:46:43 +0000
Message-ID: <46179.c419340174@nixpkgs.nixlore.dev>
In-Reply-To: <46179@nixpkgs.nixlore.dev>
References: <46179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46179#issuecomment-419340174
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46179&attempt_id=2210943b-90cd-4b27-be65-95029e100053)

Attempted: python36Packages.kubernetes, python27Packages.kubernetes

Partial log (click to expand)
```
.......                                                                  [ 86%]
kubernetes/stream/ws_client_test.py .                                    [ 88%]
kubernetes/watch/watch_test.py .......                                   [100%]

========================== 61 passed in 15.95 seconds ==========================
kubernetes/watch/watch_test.py .......                                   [100%]

========================== 61 passed in 17.24 seconds ==========================
/nix/store/y5sqf442l4jisi3dfbfijsa1glir4jyp-python3.6-kubernetes-7.0.0
/nix/store/0anr3qdpf4ldhmracdjp2qfy650238k8-python2.7-kubernetes-7.0.0
```
