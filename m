From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: runuser from utillinux doesn't work.
Date: Sun, 17 Apr 2016 15:23:02 +0000
Message-ID: <14701.c211043200@nixpkgs.nixlore.dev>
In-Reply-To: <14701@nixpkgs.nixlore.dev>
References: <14701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14701#issuecomment-211043200
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both files are shipped by `debian/util-linux.runuser.pam` and `debian/util-linux.runuser-l.pam` respectively in the original package source. It should be possible to integrate them in our own package.

Fetch http://archive.ubuntu.com/ubuntu/pool/main/u/util-linux/util-linux_2.27.1-6ubuntu3.debian.tar.xz and unpack.
