From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsmbios: re-enable python utilities
Date: Tue, 17 Apr 2018 02:34:43 +0000
Message-ID: <39022.c381812393@nixpkgs.nixlore.dev>
In-Reply-To: <39022@nixpkgs.nixlore.dev>
References: <39022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39022#issuecomment-381812393
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39022&attempt_id=72060d2b-a63e-4a91-aa93-fd3b69dc777c)

Attempted: libsmbios

Partial log (click to expand)
```
/nix/store/mf7j7fk9if90sqxjx6d6j05vn9y7lrhf-libsmbios-2.4.1/sbin/smbios-wakeup-ctl: interpreter directive changed from "/usr/bin/python3" to "/nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/bin/python3"
/nix/store/mf7j7fk9if90sqxjx6d6j05vn9y7lrhf-libsmbios-2.4.1/sbin/smbios-thermal-ctl: interpreter directive changed from "/usr/bin/python3" to "/nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/bin/python3"
/nix/store/mf7j7fk9if90sqxjx6d6j05vn9y7lrhf-libsmbios-2.4.1/sbin/smbios-battery-ctl: interpreter directive changed from "/usr/bin/python3" to "/nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/bin/python3"
/nix/store/mf7j7fk9if90sqxjx6d6j05vn9y7lrhf-libsmbios-2.4.1/sbin/smbios-keyboard-ctl: interpreter directive changed from "/usr/bin/python3" to "/nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/bin/python3"
/nix/store/mf7j7fk9if90sqxjx6d6j05vn9y7lrhf-libsmbios-2.4.1/sbin/smbios-wireless-ctl: interpreter directive changed from "/usr/bin/python3" to "/nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/bin/python3"
/nix/store/mf7j7fk9if90sqxjx6d6j05vn9y7lrhf-libsmbios-2.4.1/sbin/smbios-sys-info: interpreter directive changed from "/usr/bin/python3" to "/nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/bin/python3"
/nix/store/mf7j7fk9if90sqxjx6d6j05vn9y7lrhf-libsmbios-2.4.1/sbin/smbios-token-ctl: interpreter directive changed from "/usr/bin/python3" to "/nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/bin/python3"
checking for references to /build in /nix/store/mf7j7fk9if90sqxjx6d6j05vn9y7lrhf-libsmbios-2.4.1...
moving /nix/store/mf7j7fk9if90sqxjx6d6j05vn9y7lrhf-libsmbios-2.4.1/sbin/* to /nix/store/mf7j7fk9if90sqxjx6d6j05vn9y7lrhf-libsmbios-2.4.1/bin
/nix/store/mf7j7fk9if90sqxjx6d6j05vn9y7lrhf-libsmbios-2.4.1
```
