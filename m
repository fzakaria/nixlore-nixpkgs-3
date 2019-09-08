From: "caadar" <caadar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: On unstable channel GRUB failed with ZFS root/boot
Date: Sun, 08 Sep 2019 19:49:23 +0000
Message-ID: <63765.c529235566@nixpkgs.nixlore.dev>
In-Reply-To: <63765@nixpkgs.nixlore.dev>
References: <63765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63765#issuecomment-529235566
X-GitHub-Login: caadar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solved by setting device with boot directory as ```boot.loader.grub.device```.
