From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nginx formatter
Date: Sat, 17 Feb 2018 09:27:26 +0000
Message-ID: <34985.c366428999@nixpkgs.nixlore.dev>
In-Reply-To: <34985@nixpkgs.nixlore.dev>
References: <34985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34985#issuecomment-366428999
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34985&attempt_id=ca939529-df3f-439c-8cbe-eecc030de2ae)

Partial log (click to expand)
```
webserver: running command: sync
webserver# [  OK  ] Listening on Load/Save RF Kill Switch Status /dev/rfkill Watch.
webserver# [    5.383236] input: ImExPS/2 Generic Explorer Mouse as /devices/platform/i8042/serio1/input/input4
webserver: exit status 0
test script finished in 6.12s
cleaning up
killing webserver (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/7aww8iip618n3arzlaicg9zvwpwmgnki-vm-test-run-nginx
```
