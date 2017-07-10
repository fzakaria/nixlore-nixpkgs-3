From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add release test for installing NixOS without internet connection
Date: Mon, 10 Jul 2017 14:17:36 +0000
Message-ID: <27255.c314119376@nixpkgs.nixlore.dev>
In-Reply-To: <27255@nixpkgs.nixlore.dev>
References: <27255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27255#issuecomment-314119376
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, from the linked issue it seems like the specific problem is:

> Confirm, install media miss stuff for bootloader installation (grub/grub-efi).

So we need to add a test for that.
