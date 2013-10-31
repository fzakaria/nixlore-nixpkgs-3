From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: EFI Integration
Date: Thu, 31 Oct 2013 23:10:32 +0000
Message-ID: <1156.c27536860@nixpkgs.nixlore.dev>
In-Reply-To: <1156@nixpkgs.nixlore.dev>
References: <1156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1156#issuecomment-27536860
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In addition to that:
- get gummiboot's menu on par with grub's (profile stuff)

On Fri, Nov 1, 2013 at 12:08 AM, Shea Levy notifications@github.com wrote:

> Now that we can upgrade the kernel for the next release, we can fully
> support EFI install and boot as part of the standard release. This involves
> a few tasks:
> -  Update the default kernel to 3.10
> -  Merge iso_efi into the base ISOs
> -  Fully document the EFI install process
> -  Investigate if there's any way to boot from virtio using qemu's EFI
>   mode to fix the automated tests
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/issues/1156
> .
