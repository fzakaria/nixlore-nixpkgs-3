From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/acme: fix on i686, improve timing
Date: Sat, 12 May 2018 23:45:50 +0000
Message-ID: <40410.c388590881@nixpkgs.nixlore.dev>
In-Reply-To: <40410@nixpkgs.nixlore.dev>
References: <40410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40410#issuecomment-388590881
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40410&attempt_id=87abdde2-91ac-469c-9d97-78d0d445ec27)

Attempted: tests.acme

Partial log (click to expand)
```
webserver: running command: sync
webserver: exit status 0
test script finished in 361.69s
cleaning up
killing letsencrypt (pid 593)
killing client (pid 688)
killing webserver (pid 617)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/gciizpmwxivckz7y3bdpc5wb3634fjdl-vm-test-run-acme
```
