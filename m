From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.kuberentes: refactor
Date: Fri, 07 Sep 2018 06:46:10 +0000
Message-ID: <46179.c419340054@nixpkgs.nixlore.dev>
In-Reply-To: <46179@nixpkgs.nixlore.dev>
References: <46179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46179#issuecomment-419340054
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46179&attempt_id=2a99f24d-2616-46cd-be76-aacdb87e6f6c)

Attempted: python36Packages.kubernetes, python27Packages.kubernetes

Partial log (click to expand)
```
collected 61 items

kubernetes/config/dateutil_test.py ..                                    [  3%]
kubernetes/config/incluster_config_test.py ..........                    [ 19%]
kubernetes/config/kube_config_test.py .................................. [ 75%]
.......                                                                  [ 86%]
kubernetes/stream/ws_client_test.py .                                    [ 88%]
kubernetes/watch/watch_test.py .......                                   [100%]

========================== 61 passed in 3.07 seconds ===========================
```
