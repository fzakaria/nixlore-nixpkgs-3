From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/install-grub.pl: handle being given a partition device file
Date: Mon, 02 Mar 2015 21:07:28 +0000
Message-ID: <4310.c76822670@nixpkgs.nixlore.dev>
In-Reply-To: <4310@nixpkgs.nixlore.dev>
References: <4310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4310#issuecomment-76822670
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a bad idea, it would be nice to provide a more descriptive error mode
for partition installs which commonly confuse people.
On Mar 2, 2015 12:02 PM, "Domen Kožar" notifications@github.com wrote:

> Could we distinguish between a block device and a partition? Then alter
> someone can write an option to --force grub-install onto a partition by
> adding something like boot.loader.forcePartitionInstall .
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/4310#issuecomment-76801510.
