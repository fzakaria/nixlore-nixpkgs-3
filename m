From: "dasjoe" <dasjoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Booting off ZFS doesn't work as intended, as mount.zfs disallows legacy mounts
Date: Tue, 22 Sep 2015 20:12:15 +0000
Message-ID: <9904.c142405243@nixpkgs.nixlore.dev>
In-Reply-To: <9904@nixpkgs.nixlore.dev>
References: <9904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9904#issuecomment-142405243
X-GitHub-Login: dasjoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This got fixed by ZFS on Linux 0.6.5.1, in d9fd037
