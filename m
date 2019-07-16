From: "clojurians-org" <clojurians-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pg_cron didn't work on postgresql_10
Date: Tue, 16 Jul 2019 08:32:58 +0000
Message-ID: <64876.c511720830@nixpkgs.nixlore.dev>
In-Reply-To: <64876@nixpkgs.nixlore.dev>
References: <64876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64876#issuecomment-511720830
X-GitHub-Login: clojurians-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry, use the error version:
```
/nix/store/*-my-postgresql-10.7/bin/pg_ctl -D /home/op/my-env/nix.var/data/my-postgresql-10.7/5432/data -l /home/op/my-env/nix.var/log/my-postgresql-10.7/5432/logfile start '-o -h 127.0.0.1 -p 5432 -k /home/op/my-env/nix.var/data/my-postgresql-10.7/5432/data'
```
