From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riemann: 0.3.2 -> 0.3.3
Date: Wed, 03 Jul 2019 00:25:49 +0000
Message-ID: <64198.r257210282@nixpkgs.nixlore.dev>
In-Reply-To: <64198@nixpkgs.nixlore.dev>
References: <64198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64198#pullrequestreview-257210282
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`$ nix-review pr 64198` passes
diff LGTM
binary works

```
[3 built, 8 copied (116.3 MiB), 29.7 MiB DL]
https://github.com/NixOS/nixpkgs/pull/64198
1 package were build:
riemann
```
```
./results/riemann/bin/riemann
INFO [2019-07-02 17:23:47,892] main - riemann.bin - Loading /nix/store/5brk7gvr7yvzxf3x87j4kaw0qhhjc2hw-riemann-0.3.3/etc/riemann.config
INFO [2019-07-02 17:23:47,898] main - riemann.bin - PID 2868
INFO [2019-07-02 17:23:47,951] clojure-agent-send-off-pool-5 - riemann.transport.websockets - Websockets server 127.0.0.1 5556 online
INFO [2019-07-02 17:23:48,010] clojure-agent-send-off-pool-3 - riemann.transport.udp - UDP server 127.0.0.1 5555 16384 -1 online
INFO [2019-07-02 17:23:48,014] clojure-agent-send-off-pool-1 - riemann.transport.tcp - TCP server 127.0.0.1 5555 online
INFO [2019-07-02 17:23:48,014] main - riemann.core - Hyperspace core online
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
