From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-iso9660-image: produce stable GPT disk GUID
Date: Tue, 03 Dec 2019 20:19:02 +0000
Message-ID: <74174.c561339385@nixpkgs.nixlore.dev>
In-Reply-To: <74174@nixpkgs.nixlore.dev>
References: <74174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74174#issuecomment-561339385
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And I've tested booting from the ISO on an OSX machine as well, now, too. Held the 'C' button to boot from the CD. This put me into a grub shell (probably we held the 'C' too long?), but after giving the `normal` command on the grub prompt it successfully booted the installation.
