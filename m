From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flink: 1.3.2 -> 1.4.0
Date: Tue, 20 Feb 2018 19:07:55 +0000
Message-ID: <33143.c367084471@nixpkgs.nixlore.dev>
In-Reply-To: <33143@nixpkgs.nixlore.dev>
References: <33143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33143#issuecomment-367084471
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33143&attempt_id=277664d3-6d0d-4cb6-bf44-c5966afead09)

Partial log (click to expand)
```
/nix/store/kj53gymbwizx5gj7xnw7jsmify7dg8h8-flink-1.4.0/opt/flink/bin/start-local.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/bash"
/nix/store/kj53gymbwizx5gj7xnw7jsmify7dg8h8-flink-1.4.0/opt/flink/bin/start-scala-shell.sh: interpreter directive changed from "/bin/bash" to "/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/bash"
/nix/store/kj53gymbwizx5gj7xnw7jsmify7dg8h8-flink-1.4.0/opt/flink/bin/start-zookeeper-quorum.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/bash"
/nix/store/kj53gymbwizx5gj7xnw7jsmify7dg8h8-flink-1.4.0/opt/flink/bin/stop-cluster.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/bash"
/nix/store/kj53gymbwizx5gj7xnw7jsmify7dg8h8-flink-1.4.0/opt/flink/bin/stop-local.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/bash"
/nix/store/kj53gymbwizx5gj7xnw7jsmify7dg8h8-flink-1.4.0/opt/flink/bin/stop-zookeeper-quorum.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/bash"
/nix/store/kj53gymbwizx5gj7xnw7jsmify7dg8h8-flink-1.4.0/opt/flink/bin/taskmanager.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/bash"
/nix/store/kj53gymbwizx5gj7xnw7jsmify7dg8h8-flink-1.4.0/opt/flink/bin/yarn-session.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/bash"
/nix/store/kj53gymbwizx5gj7xnw7jsmify7dg8h8-flink-1.4.0/opt/flink/bin/zookeeper.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/bash"
/nix/store/kj53gymbwizx5gj7xnw7jsmify7dg8h8-flink-1.4.0
```
