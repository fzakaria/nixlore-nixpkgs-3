From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Live USB/DVD fails in UEFI mode
Date: Thu, 09 Apr 2015 16:32:44 +0000
Message-ID: <7132.c91283924@nixpkgs.nixlore.dev>
In-Reply-To: <7132@nixpkgs.nixlore.dev>
References: <7132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7132#issuecomment-91283924
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if nouveau(fb) could cause this. Some people complained about these. For some it helped to add "modprobe.blacklist=nouveau" as a boot option, but for some it didn't #5829.
