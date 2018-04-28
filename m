From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs is broken on kernel 4.16
Date: Sat, 28 Apr 2018 23:37:26 +0000
Message-ID: <39225.c385212706@nixpkgs.nixlore.dev>
In-Reply-To: <39225@nixpkgs.nixlore.dev>
References: <39225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39225#issuecomment-385212706
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this problem has anything to do with the initrd or LUKS. I am able to reproduce the null pointer dereference in a VM (without any LUKS or ZFS disks), whether the module is loaded in the initrd or later on.
