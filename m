From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/install-grub.pl: handle being given a partition device file
Date: Sun, 26 Oct 2014 19:16:05 +0000
Message-ID: <4310.c60528378@nixpkgs.nixlore.dev>
In-Reply-To: <4310@nixpkgs.nixlore.dev>
References: <4310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4310#issuecomment-60528378
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can install grub on a partition, so saying "device" is wrong either. If you feel tempted to use /dev/sda1 instead of /dev/sda as a new user of grub, it should be better warned in the documentation instead of being over smart.
