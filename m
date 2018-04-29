From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] util-linux: 2.31.1 -> 2.32
Date: Sun, 29 Apr 2018 23:08:43 +0000
Message-ID: <37814.c385289156@nixpkgs.nixlore.dev>
In-Reply-To: <37814@nixpkgs.nixlore.dev>
References: <37814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37814#issuecomment-385289156
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37814&attempt_id=75528573-c801-4e46-9a0b-eaf2d529f46f)

Attempted: tests.systemd

Partial log (click to expand)
```
machine# [    5.501101] display-manager[699]: (**) Power Button: Applying InputClass "Keyboard catchall"
machine# [    5.502310] display-manager[699]: (**) Power Button: Applying InputClass "evdev keyboard catchall"
machine# [    5.503446] display-manager[699]: (II) LoadModule: "evdev"
machine: exit status 0
2 out of 2 tests succeeded
test script finished in 19.35s
cleaning up
killing machine (pid 634)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
```
