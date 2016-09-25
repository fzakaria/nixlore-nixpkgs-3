From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ids: remove unused connman uid
Date: Sun, 25 Sep 2016 15:20:31 +0000
Message-ID: <18953.c249427586@nixpkgs.nixlore.dev>
In-Reply-To: <18953@nixpkgs.nixlore.dev>
References: <18953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18953#issuecomment-249427586
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`notbit` and `monetdb` are also unused.
`smbguest` is reserved but commented as unused
`lxd` gid is reserved but commented as unused, uid is commented out

When I "removed" `monetdb` I was unsure whether we should keep it in the file until we really need to reallocate. 

Also the uids and gids have drifted again. If it's possible, we should have only one attrset for uid and gid in my opinion...
