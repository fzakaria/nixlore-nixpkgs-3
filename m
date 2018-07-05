From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_IPFS:_cannot_change_owner_and_permissions_of_=E2=80=98/ipns?= =?utf-8?q?=E2=80=99?=
Date: Thu, 05 Jul 2018 22:20:03 +0000
Message-ID: <42672.c402869415@nixpkgs.nixlore.dev>
In-Reply-To: <42672@nixpkgs.nixlore.dev>
References: <42672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42672#issuecomment-402869415
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe ipfs is already supposed to be dead when this runs, so I just added some `umount -l` commands before the `install` ones to hopefully avoid the zombie fuse mounts interfering with things.
