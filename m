From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "How to install NixOS from Linux" instructions don't work
Date: Fri, 15 Apr 2016 05:19:51 +0000
Message-ID: <14680.c210290530@nixpkgs.nixlore.dev>
In-Reply-To: <14680@nixpkgs.nixlore.dev>
References: <14680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14680#issuecomment-210290530
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because you have to install nix, and the nixos tools, and somehow unmount
root, then overwrite the disk and reboot.
On Thu, Apr 14, 2016 at 9:41 PM joachifm notifications@github.com wrote:

> Those instructions are ridiculously complex ... When you're installing
> from a live cd, all you basically do is: partition the disk, install file
> systems, mount the rootfs on /mnt, then run nixos-install targeting /mnt
> as the rootfs. I don't know why that wouldn't work from any other running
> Linux system.
> 
> —
> You are receiving this because you are subscribed to this thread.
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/14680#issuecomment-210285048
