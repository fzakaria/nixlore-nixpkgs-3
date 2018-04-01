From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_1_10: 1.10 -> 1.10.1, g_1_9: 1.9.4 -> 1.9.5
Date: Sun, 01 Apr 2018 11:57:30 +0000
Message-ID: <38233.c377781719@nixpkgs.nixlore.dev>
In-Reply-To: <38233@nixpkgs.nixlore.dev>
References: <38233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38233#issuecomment-377781719
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38233&attempt_id=9ed10ee9-fca6-4ec1-8160-4962743b2607)

Attempted: go_1_10, go_1_9

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/1cwykw0y69hfzg18rnyaaf09qmq8awa4-go-1.9.5

##### ../test/bench/go1
testing: warning: no tests to run
PASS
ok      _/nix/store/mq3abn6w0larkrmjsk203x3cp451md4r-go-1.10.1/share/go/test/bench/go1  29.334s

##### ../test
building of '/nix/store/j5glijam5hvnvwc3g6asd8yjf049nr9j-go-1.10.1.drv' timed out after 1800 seconds
[31;1merror:[0m build of '/nix/store/j5glijam5hvnvwc3g6asd8yjf049nr9j-go-1.10.1.drv' failed
```
