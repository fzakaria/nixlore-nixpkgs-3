From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chmod cannot operate on dangling symlink
Date: Wed, 28 Nov 2018 21:04:38 +0000
Message-ID: <51025.c442604018@nixpkgs.nixlore.dev>
In-Reply-To: <51025@nixpkgs.nixlore.dev>
References: <51025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51025#issuecomment-442604018
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure. Nothing found:
```shell
[root@nixos:~]# symlinks -r /nix/var/nix/profiles/per-user/root/channels/nixos
[root@nixos:~]#

[root@nixos:~]# find . /nix/var/nix/profiles/per-user/root/channels/nixos -type l -xtype l
[root@nixos:~]#
```
