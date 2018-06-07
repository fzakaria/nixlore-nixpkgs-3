From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pxelinux doesn't support UEFI
Date: Thu, 07 Jun 2018 10:11:34 +0000
Message-ID: <41403.c395368121@nixpkgs.nixlore.dev>
In-Reply-To: <41403@nixpkgs.nixlore.dev>
References: <41403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41403#issuecomment-395368121
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC, specifying `initrd=initrd` on the kernel command line is required with EFI booting for some reason (edit: when booting with iPXE, that is).
