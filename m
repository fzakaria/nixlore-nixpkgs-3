From: "dontdieych" <dontdieych@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-install failed. - "Died at ... update-users-groups.pl"
Date: Fri, 28 Nov 2014 10:19:28 +0000
Message-ID: <5163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5163
X-GitHub-Login: dontdieych
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I failed boot from unstable graphical/minimal iso. It showed just black blank screen.

So, I'm following this manual from Arch linux using chroot method.

https://nixos.org/wiki/How_to_install_NixOS_from_Linux

At 'nixos-install' step, I got this error.

```
... [snip] ...
updating GRUB 2 menu...
installing the GRUB 2 boot loader on /dev/sdb...
Installing for i386-pc platform.
/proc/devices: No entry for device-mapper found
/proc/devices: No entry for device-mapper found
/proc/devices: No entry for device-mapper found
/proc/devices: No entry for device-mapper found
/proc/devices: No entry for device-mapper found
Installation finished. No error reported.
setting up /etc...
perl: warning: Setting locale failed.
perl: warning: Please check that your locale settings:
        LANGUAGE = "",
        LC_ALL = "",
        LC_PAPER = "en_US.UTF-8",
        LC_ADDRESS = "en_US.UTF-8",
        LC_MONETARY = "en_US.UTF-8",
        LC_NUMERIC = "en_US.UTF-8",
        LC_TELEPHONE = "en_US.UTF-8",
        LC_MESSAGES = "en_US.UTF-8",
        LC_IDENTIFICATION = "en_US.UTF-8",
        LC_COLLATE = "en_US.UTF-8",
        LC_MEASUREMENT = "en_US.UTF-8",
        LC_CTYPE = "en_US.UTF-8",
        LC_TIME = "",
        LC_NAME = "en_US.UTF-8",
        LANG = ""
    are supported and installed on your system.
perl: warning: Falling back to the standard locale ("C").
perl: warning: Setting locale failed.
perl: warning: Please check that your locale settings:
        LANGUAGE = "",
        LC_ALL = "",
        LC_PAPER = "en_US.UTF-8",
        LC_ADDRESS = "en_US.UTF-8",
        LC_MONETARY = "en_US.UTF-8",
        LC_NUMERIC = "en_US.UTF-8",
        LC_TELEPHONE = "en_US.UTF-8",
        LC_MESSAGES = "en_US.UTF-8",
        LC_IDENTIFICATION = "en_US.UTF-8",
        LC_COLLATE = "en_US.UTF-8",
        LC_MEASUREMENT = "en_US.UTF-8",
        LC_CTYPE = "en_US.UTF-8",
        LC_TIME = "",
        LC_NAME = "en_US.UTF-8",
        LANG = ""
    are supported and installed on your system.
perl: warning: Falling back to the standard locale ("C").
Died at /nix/store/cs2ayqmqaa6wr0hbxjq02q44ir8flcd2-update-users-groups.pl line 135.
/nix/var/nix/profiles/system/activate: line 292: /proc/sys/kernel/hotplug: No such file or directory
```

Tell me anything what you want for investigation.

Thanks.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5163
