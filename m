From: "sveitser" <sveitser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Live USB/DVD fails in UEFI mode
Date: Thu, 22 Aug 2019 14:53:38 +0000
Message-ID: <7132.c523940960@nixpkgs.nixlore.dev>
In-Reply-To: <7132@nixpkgs.nixlore.dev>
References: <7132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7132#issuecomment-523940960
X-GitHub-Login: sveitser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nonetheless, I still get `mount: mounting /dev/root on /mnt-root/iso failed: No such file or directory`.

I was having this problem too and eventually "solved" it by using an external SSD as bootable medium. I think there was something wrong with my USB stick. I ran into a similar sounding problem when trying to boot ubuntu from said USB stick.
