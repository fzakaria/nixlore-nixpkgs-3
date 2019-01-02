From: "peel" <peel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing NixOS on EFI based Intel NUC using USB stick does not output to VGA console
Date: Wed, 02 Jan 2019 18:54:11 +0000
Message-ID: <49511.c450950239@nixpkgs.nixlore.dev>
In-Reply-To: <49511@nixpkgs.nixlore.dev>
References: <49511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49511#issuecomment-450950239
X-GitHub-Login: peel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@michas2 apparently you need to update BIOS as it introduces support for Linux on NUC8ixBEH family: https://downloadcenter.intel.com/download/28394/BIOS-Update-BECFL357-86A-?product=126140
Had the same issue and updating BIOS solved it by updating. Works flawless now.
