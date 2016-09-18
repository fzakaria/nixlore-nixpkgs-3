From: "moll" <moll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/install-grub.pl: handle being given a partition device file
Date: Sun, 18 Sep 2016 21:04:01 +0000
Message-ID: <4310.c247878826@nixpkgs.nixlore.dev>
In-Reply-To: <4310@nixpkgs.nixlore.dev>
References: <4310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4310#issuecomment-247878826
X-GitHub-Login: moll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stumbled upon the same issue of trying to install GRUB directly to `/dev/vda`. This requires using `grub-install --force`, which the Perl script orchestrating it all doesn't support. Currently required editing that Perl script manually to get the installation to finish.
