From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlangR19: 19.3.6.6 -> 19.3.6.11
Date: Thu, 27 Sep 2018 08:42:41 +0000
Message-ID: <47367.c425008994@nixpkgs.nixlore.dev>
In-Reply-To: <47367@nixpkgs.nixlore.dev>
References: <47367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47367#issuecomment-425008994
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47367&attempt_id=298a3349-0d90-42d3-8040-ed9bbc1aa1ae)

Attempted: erlangR19

Partial log (click to expand)
```
/nix/store/lybak7zc2b3zz2lg1zq87k2lqw3qgzk6-erlang-19.3.6.11/lib/erlang/Install: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/lybak7zc2b3zz2lg1zq87k2lqw3qgzk6-erlang-19.3.6.11/lib/erlang/misc/makewhatis: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/lybak7zc2b3zz2lg1zq87k2lqw3qgzk6-erlang-19.3.6.11/lib/erlang/misc/format_man_pages: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/lybak7zc2b3zz2lg1zq87k2lqw3qgzk6-erlang-19.3.6.11/lib/erlang/bin/start_erl: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/lybak7zc2b3zz2lg1zq87k2lqw3qgzk6-erlang-19.3.6.11/lib/erlang/bin/erl: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/lybak7zc2b3zz2lg1zq87k2lqw3qgzk6-erlang-19.3.6.11/lib/erlang/bin/start: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/lybak7zc2b3zz2lg1zq87k2lqw3qgzk6-erlang-19.3.6.11...
wrong ELF type
wrong ELF type
/nix/store/lybak7zc2b3zz2lg1zq87k2lqw3qgzk6-erlang-19.3.6.11
```
