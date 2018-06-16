From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Allow building systemd without libmicrohttpd
Date: Sat, 16 Jun 2018 02:43:56 +0000
Message-ID: <41970.c397781097@nixpkgs.nixlore.dev>
In-Reply-To: <41970@nixpkgs.nixlore.dev>
References: <41970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41970#issuecomment-397781097
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41970&attempt_id=2e6468ff-0a5a-4465-b81d-b3a9f901e3a4)

Attempted: tests.systemd

Partial log (click to expand)
```
machine# [   13.305820] display-manager[733]: (II) This device may have been added with another device file.
machine# [   13.307401] display-manager[733]: (II) config/udev: Adding input device (unnamed) (/dev/tty10)
machine# [   13.309294] display-manager[733]: (II) No input driver specified, ignoring this device.
machine# [   13.311321] display-manager[733]: (II) This device may have been added with another device file.
2 out of 2 tests succeeded
test script finished in 40.05s
cleaning up
killing machine (pid 623)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
```
