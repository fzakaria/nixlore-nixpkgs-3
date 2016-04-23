From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS fails to boot after upgrade and *none* of the 15 other versions work either
Date: Sat, 23 Apr 2016 12:56:36 +0000
Message-ID: <14789.c213736466@nixpkgs.nixlore.dev>
In-Reply-To: <14789@nixpkgs.nixlore.dev>
References: <14789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14789#issuecomment-213736466
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For future reference: 

`mount -t zfs -o zfsutil zpool/nixos /mymountpoint` can be used as a hack to not have to set zfs mountpoint variables.
