From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS root pool import in initrd slow - 2 min 25 secs
Date: Thu, 19 Jul 2018 18:57:22 +0000
Message-ID: <43797.c406379878@nixpkgs.nixlore.dev>
In-Reply-To: <43797@nixpkgs.nixlore.dev>
References: <43797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43797#issuecomment-406379878
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

clever and sphalerite said to add boot.debug1devices to the grub kernel line so it drops directly to shell. Importing pool, listing datasets and loading encryption key were all done swiftly.... pool import took about 1 sec or so.

https://images.sjau.ch/img/5250317d.jpg
