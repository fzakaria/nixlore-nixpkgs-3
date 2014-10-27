From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Mon, 27 Oct 2014 13:01:20 +0000
Message-ID: <4678.c60588513@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-60588513
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I believe having a working iso installer outweighs the need to have common boot entries, since it happens (also happened to me) that unetbootin iso does not work at all.
If a memtest is wanted in the iso, just put it there always regardless of the host configuration.
I agree with you, but I'd please you not to make that feature a blocker for 14.11. Further features can be implemented afterwards.
