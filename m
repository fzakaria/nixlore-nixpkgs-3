From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager cannot save settings anymore
Date: Thu, 01 May 2014 15:37:40 +0000
Message-ID: <2448.c41921463@nixpkgs.nixlore.dev>
In-Reply-To: <2448@nixpkgs.nixlore.dev>
References: <2448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2448#issuecomment-41921463
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a process. Rebuilding nixos does not kill the spawned process.

On Thu, May 1, 2014 at 11:51 AM, Bjørn Forsman notifications@github.comwrote:

> Hm, adding dconf to systemPackages and running "nixos-rebuild test" fixes
> it. But removing dconf and re-running "nixos-rebuild test" doesn't undo the
> fix. It seems that dconf stays active until I reboot. :/ Running systemctl
> restart dbus.service afterwards doesn't help either.
> 
> What makes dconf "stick around" in the system like that?
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/issues/2448#issuecomment-41896356
> .

## 

www.debian.org - The Universal Operating System
