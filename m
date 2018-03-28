From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dovecot: 2.3.0.1 -> 2.3.1
Date: Wed, 28 Mar 2018 16:04:44 +0000
Message-ID: <38000.c376941942@nixpkgs.nixlore.dev>
In-Reply-To: <38000@nixpkgs.nixlore.dev>
References: <38000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38000#issuecomment-376941942
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38000&attempt_id=dda682ef-50cf-4ce2-9381-a81313ecd087)

Attempted: dovecot_pigeonhole

Partial log (click to expand)
```
building '/nix/store/12jq68yfs16d8lvc26z26n0hk6lcf1h2-dovecot-2.3-pigeonhole-0.5.1.tar.gz.drv'...
waiting for locks or build slots...

trying http://pigeonhole.dovecot.org/releases/2.3/dovecot-2.3-pigeonhole-0.5.1.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   263  100   263    0     0    804      0 --:--:-- --:--:-- --:--:--   804
100 1750k  100 1750k    0     0  1305k      0  0:00:01  0:00:01 --:--:-- 3758k
warning: SQLite database '/nix/var/nix/db/db.sqlite' is busy
/nix/store/c7kcgz6hyrmh6zdf5a4mh5l0zxffksmg-dovecot-pigeonhole-0.5.1
```
