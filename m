From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Orange Pi One - ARM install.
Date: Mon, 16 Oct 2017 11:22:52 +0000
Message-ID: <29569.c336857792@nixpkgs.nixlore.dev>
In-Reply-To: <29569@nixpkgs.nixlore.dev>
References: <29569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29569#issuecomment-336857792
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My logs, from `journalctl --directory=var/log/journal -p err`:

```
-- Logs begin at Thu 1970-01-01 10:00:20 AEST, end at Thu 1970-01-01 10:15:34 AEST. --
Jan 01 10:00:20 nixos kernel: /cpus/cpu@0 missing clock-frequency property
Jan 01 10:00:20 nixos kernel: /cpus/cpu@1 missing clock-frequency property
Jan 01 10:00:20 nixos kernel: /cpus/cpu@2 missing clock-frequency property
Jan 01 10:00:20 nixos kernel: /cpus/cpu@3 missing clock-frequency property
Jan 01 10:00:20 nixos kernel: dmi: Firmware registration failed.
Jan 01 10:00:20 nixos systemd-modules-load[411]: Failed to find module 'snd_pcm_oss'
Jan 01 10:00:21 nixos systemd-udevd[428]: Specified group 'kvm' unknown
-- Reboot --
Jan 01 10:00:23 nixos kernel: /cpus/cpu@0 missing clock-frequency property
Jan 01 10:00:23 nixos kernel: /cpus/cpu@1 missing clock-frequency property
Jan 01 10:00:23 nixos kernel: /cpus/cpu@2 missing clock-frequency property
Jan 01 10:00:23 nixos kernel: /cpus/cpu@3 missing clock-frequency property
Jan 01 10:00:23 nixos kernel: dmi: Firmware registration failed.
Jan 01 10:00:23 nixos systemd-modules-load[436]: Failed to find module 'snd_pcm_oss'
Jan 01 10:00:23 nixos systemd-udevd[456]: Specified group 'kvm' unknown
-- Reboot --
Jan 01 10:00:24 nixos dhcpcd[586]: no valid interfaces found
-- Reboot --
Jan 01 10:00:27 nixos dhcpcd[616]: no valid interfaces found
-- Reboot --
Jan 01 10:00:54 nixos dhcpcd[586]: timed out
-- Reboot --
Jan 01 10:00:57 nixos dhcpcd[616]: timed out
```
