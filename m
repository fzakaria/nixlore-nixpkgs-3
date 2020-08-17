From: "dps-910" <dps-910@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl88x2bu: init at 2020-03-05
Date: Mon, 17 Aug 2020 13:17:39 +0000
Message-ID: <82032.c674875911@nixpkgs.nixlore.dev>
In-Reply-To: <82032@nixpkgs.nixlore.dev>
References: <82032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82032#issuecomment-674875911
X-GitHub-Login: dps-910
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My setup is a little different, and I'm a bit unsure this tests the issue. Could you run exactly this:
> 
> ```
> sudo su -l
> nix-channel --update
> nix-channel --list
> nix search -u rtl88x2bu
> ```

```
[david@nixos:~]$ sudo su -l
[sudo] password for david: 

[root@nixos:~]# nix-channel --update
unpacking channels...

[root@nixos:~]# nix-channel --list
nixos https://nixos.org/channels/nixos-20.03
nixos-unstable https://nixos.org/channels/nixos-unstable

[root@nixos:~]# nix search -u rtl88x2bu 
* nixos-unstable.linuxPackages-libre.rtl88x2bu (rtl88x2bu)
  Realtek rtl88x2bu driver

* nixos-unstable.linuxPackages.rtl88x2bu (rtl88x2bu)
  Realtek rtl88x2bu driver

* nixos-unstable.linuxPackages_4_14.rtl88x2bu (rtl88x2bu)
  Realtek rtl88x2bu driver

* nixos-unstable.linuxPackages_4_19.rtl88x2bu (rtl88x2bu)
  Realtek rtl88x2bu driver

* nixos-unstable.linuxPackages_4_4.rtl88x2bu (rtl88x2bu)
  Realtek rtl88x2bu driver

* nixos-unstable.linuxPackages_4_9.rtl88x2bu (rtl88x2bu)
  Realtek rtl88x2bu driver

* nixos-unstable.linuxPackages_5_4.rtl88x2bu (rtl88x2bu)
  Realtek rtl88x2bu driver

* nixos-unstable.linuxPackages_5_7.rtl88x2bu (rtl88x2bu)
  Realtek rtl88x2bu driver

* nixos-unstable.linuxPackages_hardened.rtl88x2bu (rtl88x2bu)
  Realtek rtl88x2bu driver

* nixos-unstable.linuxPackages_hardkernel_4_14.rtl88x2bu (rtl88x2bu)
  Realtek rtl88x2bu driver

* nixos-unstable.linuxPackages_hardkernel_latest.rtl88x2bu (rtl88x2bu)
  Realtek rtl88x2bu driver

* nixos-unstable.linuxPackages_latest-libre.rtl88x2bu (rtl88x2bu)
  Realtek rtl88x2bu driver

* nixos-unstable.linuxPackages_latest.rtl88x2bu (rtl88x2bu)
  Realtek rtl88x2bu driver

* nixos-unstable.linuxPackages_latest_hardened.rtl88x2bu (rtl88x2bu)
  Realtek rtl88x2bu driver

* nixos-unstable.linuxPackages_latest_xen_dom0.rtl88x2bu (rtl88x2bu)
  Realtek rtl88x2bu driver

* nixos-unstable.linuxPackages_latest_xen_dom0_hardened.rtl88x2bu (rtl88x2bu)
```
