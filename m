From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/zfs/zed: email notifications are missing the hostname
Date: Fri, 15 May 2020 06:29:56 +0000
Message-ID: <87823.c629055130@nixpkgs.nixlore.dev>
In-Reply-To: <87823@nixpkgs.nixlore.dev>
References: <87823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87823#issuecomment-629055130
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@datafoo you need to add it here: https://github.com/NixOS/nixpkgs/blob/f6bfb371cba2b5a02f200c2747c1fe2c72bd782f/nixos/modules/tasks/filesystems/zfs.nix#L436

You can rebuild your own NixOS using the instructions from here: https://nixos.org/nixpkgs/manual/#submitting-changes-making-patches
```
$ sudo nixos-rebuild test -I nixpkgs=<path to your local nixpkgs folder> --fast
```
