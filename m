From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "How to install NixOS from Linux" instructions don't work
Date: Fri, 15 Apr 2016 04:41:02 +0000
Message-ID: <14680.c210285048@nixpkgs.nixlore.dev>
In-Reply-To: <14680@nixpkgs.nixlore.dev>
References: <14680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14680#issuecomment-210285048
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those instructions are ridiculously complex ... When you're installing from a live cd, all you basically do is: partition the disk, install file systems, mount the rootfs on `/mnt`, then run nixos-install targeting `/mnt` as the rootfs. I don't know why that wouldn't work from any other running Linux system.
EDIT: if not, then THAT's what needs to be fixed, IMO.
