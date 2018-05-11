From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: use a different mirror / archive
Date: Fri, 11 May 2018 14:45:10 +0000
Message-ID: <40354.c388385276@nixpkgs.nixlore.dev>
In-Reply-To: <40354@nixpkgs.nixlore.dev>
References: <40354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40354#issuecomment-388385276
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40354&attempt_id=e6463d41-e0fa-44f5-b95f-fea1f60b8de5)

Attempted: ncurses

Partial log (click to expand)
```
rmdir: failed to remove '/nix/store/1ivjhxnw8ckgw73g7gjca89nqmyrcwj3-ncurses-6.0-20171125-dev/bin': Directory not empty
Moving /nix/store/1ivjhxnw8ckgw73g7gjca89nqmyrcwj3-ncurses-6.0-20171125-dev/bin/tabs to /nix/store/9zk8dychqrj9vkj6bdmr1qvf2cznwraf-ncurses-6.0-20171125/bin/tabs
rmdir: failed to remove '/nix/store/1ivjhxnw8ckgw73g7gjca89nqmyrcwj3-ncurses-6.0-20171125-dev/bin': Directory not empty
Moving /nix/store/1ivjhxnw8ckgw73g7gjca89nqmyrcwj3-ncurses-6.0-20171125-dev/bin/tic to /nix/store/9zk8dychqrj9vkj6bdmr1qvf2cznwraf-ncurses-6.0-20171125/bin/tic
rmdir: failed to remove '/nix/store/1ivjhxnw8ckgw73g7gjca89nqmyrcwj3-ncurses-6.0-20171125-dev/bin': Directory not empty
Moving /nix/store/1ivjhxnw8ckgw73g7gjca89nqmyrcwj3-ncurses-6.0-20171125-dev/bin/tput to /nix/store/9zk8dychqrj9vkj6bdmr1qvf2cznwraf-ncurses-6.0-20171125/bin/tput
rmdir: failed to remove '/nix/store/1ivjhxnw8ckgw73g7gjca89nqmyrcwj3-ncurses-6.0-20171125-dev/bin': Directory not empty
Moving /nix/store/1ivjhxnw8ckgw73g7gjca89nqmyrcwj3-ncurses-6.0-20171125-dev/bin/tset to /nix/store/9zk8dychqrj9vkj6bdmr1qvf2cznwraf-ncurses-6.0-20171125/bin/tset
rmdir: failed to remove '/nix/store/1ivjhxnw8ckgw73g7gjca89nqmyrcwj3-ncurses-6.0-20171125-dev/bin': Directory not empty
/nix/store/9zk8dychqrj9vkj6bdmr1qvf2cznwraf-ncurses-6.0-20171125
```
