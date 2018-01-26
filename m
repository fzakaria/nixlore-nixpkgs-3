From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Modern RabbitMQ
Date: Fri, 26 Jan 2018 22:30:17 +0000
Message-ID: <34265.r91988555@nixpkgs.nixlore.dev>
In-Reply-To: <34265@nixpkgs.nixlore.dev>
References: <34265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34265#pullrequestreview-91988555
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-linux

```
gzipping man pages under /nix/store/8bb2njibgd65c8vqd560jxisl535jazx-rabbitmq-server-3.7.2/share/man/
strip is /nix/store/mdyy001q67hiks0g24ra53z7ckm4jfr4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8bb2njibgd65c8vqd560jxisl535jazx-rabbitmq-server-3.7.2/sbin 
patching script interpreter paths in /nix/store/8bb2njibgd65c8vqd560jxisl535jazx-rabbitmq-server-3.7.2
/nix/store/8bb2njibgd65c8vqd560jxisl535jazx-rabbitmq-server-3.7.2/escript/rabbitmq-diagnostics: interpreter directive changed from " /usr/bin/env escript" to "/nix/store/2sd8mmc3kah6q8fm2jvi1838q5f4yc9g-erlang-19.3.6.4/bin/escript"
/nix/store/8bb2njibgd65c8vqd560jxisl535jazx-rabbitmq-server-3.7.2/escript/rabbitmq-plugins: interpreter directive changed from " /usr/bin/env escript" to "/nix/store/2sd8mmc3kah6q8fm2jvi1838q5f4yc9g-erlang-19.3.6.4/bin/escript"
/nix/store/8bb2njibgd65c8vqd560jxisl535jazx-rabbitmq-server-3.7.2/escript/rabbitmqctl: interpreter directive changed from " /usr/bin/env escript" to "/nix/store/2sd8mmc3kah6q8fm2jvi1838q5f4yc9g-erlang-19.3.6.4/bin/escript"
checking for references to /tmp/nix-build-rabbitmq-server-3.7.2.drv-0 in /nix/store/8bb2njibgd65c8vqd560jxisl535jazx-rabbitmq-server-3.7.2...
moving /nix/store/8bb2njibgd65c8vqd560jxisl535jazx-rabbitmq-server-3.7.2/sbin/* to /nix/store/8bb2njibgd65c8vqd560jxisl535jazx-rabbitmq-server-3.7.2/bin
/nix/store/8bb2njibgd65c8vqd560jxisl535jazx-rabbitmq-server-3.7.2
```
