From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp2: 1.31.0 -> 1.32.0
Date: Tue, 22 May 2018 23:36:49 +0000
Message-ID: <40943.c391174252@nixpkgs.nixlore.dev>
In-Reply-To: <40943@nixpkgs.nixlore.dev>
References: <40943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40943#issuecomment-391174252
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40943&attempt_id=d67e39e3-9a17-44ca-8d65-e47c600d4222)

Attempted: tests.nghttpx

Partial log (click to expand)
```
webserver# [  145.668411] dhcpcd[661]: eth0: adding default route via 10.0.2.2
webserver: exit status 0
test script finished in 147.97s
cleaning up
killing proxy (pid 593)
killing client (pid 605)
killing webserver (pid 617)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/i7sbz05mgbmmkhhq22ras9rf5hbdp79g-vm-test-run-nghttpx
```
