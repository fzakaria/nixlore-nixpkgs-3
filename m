From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlangR20: 20.3.2 -> 20.3.8
Date: Mon, 18 Jun 2018 20:19:54 +0000
Message-ID: <42170.c398182392@nixpkgs.nixlore.dev>
In-Reply-To: <42170@nixpkgs.nixlore.dev>
References: <42170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42170#issuecomment-398182392
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42170&attempt_id=4657fba4-7615-4d83-b29c-d2ea7837d571)

Attempted: erlangR20

Partial log (click to expand)
```
/nix/store/6y23lr8qzhywfg1vhi2bqi32p4imhglq-erlang-20.3.8/lib/erlang/lib/inets-6.5.2/examples/server_root/cgi-bin/printenv.sh: interpreter directive changed from "/bin/sh" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/sh"
/nix/store/6y23lr8qzhywfg1vhi2bqi32p4imhglq-erlang-20.3.8/lib/erlang/lib/inets-6.5.2/priv/bin/runcgi.sh: interpreter directive changed from "/bin/sh" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/sh"
/nix/store/6y23lr8qzhywfg1vhi2bqi32p4imhglq-erlang-20.3.8/lib/erlang/lib/observer-2.7/priv/bin/etop: interpreter directive changed from "/bin/sh " to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/sh"
/nix/store/6y23lr8qzhywfg1vhi2bqi32p4imhglq-erlang-20.3.8/lib/erlang/lib/observer-2.7/priv/bin/cdv: interpreter directive changed from "/bin/sh " to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/sh"
/nix/store/6y23lr8qzhywfg1vhi2bqi32p4imhglq-erlang-20.3.8/lib/erlang/lib/edoc-0.9.2/priv/edoc_generate: interpreter directive changed from "/bin/sh" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/6y23lr8qzhywfg1vhi2bqi32p4imhglq-erlang-20.3.8...
wrong ELF type
wrong ELF type
wrong ELF type
/nix/store/6y23lr8qzhywfg1vhi2bqi32p4imhglq-erlang-20.3.8
```
