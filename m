From: "bjeanes" <bjeanes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Live USB/DVD fails in UEFI mode
Date: Mon, 01 Apr 2019 22:31:53 +0000
Message-ID: <7132.c478771120@nixpkgs.nixlore.dev>
In-Reply-To: <7132@nixpkgs.nixlore.dev>
References: <7132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7132#issuecomment-478771120
X-GitHub-Login: bjeanes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having this same `mount: mounting /dev/root on /mnt-root/iso failed: No such file or directory` error.

I am on macOS so am not sure how to rename the partition. I tried `diskutil rename` but that only works with mounted partitions, but macOS can't read this disk to mount it.

I tried `brew install mtools` to get `mlabel` but it seems to have a different set of flags than what @chris-martin posted and trying to go based on the `man` pages isn't leading me anywhere. I'm just getting a non-0 exit status without any useful error message...
