From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Disabling UEFI booting
Date: Sat, 08 Jul 2017 17:52:46 +0000
Message-ID: <27233.c313871019@nixpkgs.nixlore.dev>
In-Reply-To: <27233@nixpkgs.nixlore.dev>
References: <27233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27233#issuecomment-313871019
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently installed with legacy BIOS support by following the manual. There is documentation on how to build ISOs. Together they form a solution to your problem. I have never heard of UEFI support being present have any impact. In the remote case this is the case, you could find all the kernel options related to UEFI and compile yourself a custom kernel (this too, is documented). See https://wiki.archlinux.org/index.php/Unified_Extensible_Firmware_Interface#Linux_Kernel_Config_options_for_UEFI.

Please close this issue with a comment of how it all went.
