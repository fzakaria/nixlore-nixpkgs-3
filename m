From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Modern RabbitMQ
Date: Tue, 25 Sep 2018 08:52:23 +0000
Message-ID: <34265.c424259503@nixpkgs.nixlore.dev>
In-Reply-To: <34265@nixpkgs.nixlore.dev>
References: <34265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34265#issuecomment-424259503
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34265&attempt_id=dba043b9-006f-40c5-99db-ec8eaff9f59b)

Attempted: rabbitmq-server

Partial log (click to expand)
```
/nix/store/pqfpya2v3m44abrkdp101mjhmwi8blv3-rabbitmq-server-3.7.8/escript/rabbitmqctl: interpreter directive changed from " /usr/bin/env escript" to "/nix/store/8imgai416j7ih0yn3ma3mdvc9b8f3a6a-erlang-20.3.8/bin/escript"
/nix/store/pqfpya2v3m44abrkdp101mjhmwi8blv3-rabbitmq-server-3.7.8/escript/rabbitmq-diagnostics: interpreter directive changed from " /usr/bin/env escript" to "/nix/store/8imgai416j7ih0yn3ma3mdvc9b8f3a6a-erlang-20.3.8/bin/escript"
/nix/store/pqfpya2v3m44abrkdp101mjhmwi8blv3-rabbitmq-server-3.7.8/escript/rabbitmq-plugins: interpreter directive changed from " /usr/bin/env escript" to "/nix/store/8imgai416j7ih0yn3ma3mdvc9b8f3a6a-erlang-20.3.8/bin/escript"
moving /nix/store/pqfpya2v3m44abrkdp101mjhmwi8blv3-rabbitmq-server-3.7.8/sbin/* to /nix/store/pqfpya2v3m44abrkdp101mjhmwi8blv3-rabbitmq-server-3.7.8/bin
gzipping man pages under /nix/store/47rkpi7s4hp60qa9rd2gn4n5njmg3mv9-rabbitmq-server-3.7.8-man/share/man/
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/47rkpi7s4hp60qa9rd2gn4n5njmg3mv9-rabbitmq-server-3.7.8-man
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/kllsiq1c0kzhkn7yy9gw23h9h0y8h2ax-rabbitmq-server-3.7.8-doc
/nix/store/pqfpya2v3m44abrkdp101mjhmwi8blv3-rabbitmq-server-3.7.8
```
