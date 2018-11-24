From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvisor: init at 2018-11-10
Date: Sat, 24 Nov 2018 18:28:58 +0000
Message-ID: <50218.c441386730@nixpkgs.nixlore.dev>
In-Reply-To: <50218@nixpkgs.nixlore.dev>
References: <50218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50218#issuecomment-441386730
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50218&attempt_id=9f7e78e8-3f8b-4317-95d8-c0c4cfc00a4d)

Attempted: gvisor

Partial log (click to expand)
```
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   155    0   155    0     0    734      0 --:--:-- --:--:-- --:--:--   734
100 1735k    0 1735k    0     0  1521k      0 --:--:--  0:00:01 --:--:-- 3916k
unpacking source archive /build/d97ccfa346d23d99dcbe634a10fa5d81b089100d.tar.gz
cannot link '/nix/store/.links/1cnjyagqg3s6b6v6j675ryhzk9q9f6fhd88v0dyqw8w6s5b07r7x' to '/nix/store/zwzcdh5x9wr3pq0n6vdzcpgrjcnixr7f-source/pkg/sentry/kernel/g3doc/run_states.dot': No space left on device
cannot link '/nix/store/.links/1s37c4s9a74nv7j6xxydif20a7ljydlj8y4z3p69n1dahnn6m7gq' to '/nix/store/zwzcdh5x9wr3pq0n6vdzcpgrjcnixr7f-source/pkg/sentry/mm/mm.go': No space left on device
cannot link '/nix/store/.links/0wymhb94n99vs4yf3vjb4gmlva43hcfnbrvac9wldjd85aaznhxp' to '/nix/store/zwzcdh5x9wr3pq0n6vdzcpgrjcnixr7f-source/pkg/sentry/fs/proc/uptime.go': No space left on device
warning: path '/nix/store/zwzcdh5x9wr3pq0n6vdzcpgrjcnixr7f-source' claims to be content-addressed but isn't
error: unexpected end-of-file
```
