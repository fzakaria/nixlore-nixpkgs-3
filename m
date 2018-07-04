From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsmbios: 2.4.1 -> 2.4.2
Date: Wed, 04 Jul 2018 05:18:11 +0000
Message-ID: <42983.c402365817@nixpkgs.nixlore.dev>
In-Reply-To: <42983@nixpkgs.nixlore.dev>
References: <42983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42983#issuecomment-402365817
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42983&attempt_id=2fa2f2dd-2c9d-4b8c-aaef-2315794080b6)

Attempted: libsmbios

Partial log (click to expand)
```
/nix/store/38kz148d7anxsqcchlqmqjcb4mi34158-libsmbios-2.4.2/sbin/smbios-passwd: interpreter directive changed from "/usr/bin/python3" to "/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/bin/python3"
/nix/store/38kz148d7anxsqcchlqmqjcb4mi34158-libsmbios-2.4.2/sbin/smbios-wakeup-ctl: interpreter directive changed from "/usr/bin/python3" to "/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/bin/python3"
/nix/store/38kz148d7anxsqcchlqmqjcb4mi34158-libsmbios-2.4.2/sbin/smbios-wireless-ctl: interpreter directive changed from "/usr/bin/python3" to "/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/bin/python3"
/nix/store/38kz148d7anxsqcchlqmqjcb4mi34158-libsmbios-2.4.2/sbin/smbios-thermal-ctl: interpreter directive changed from "/usr/bin/python3" to "/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/bin/python3"
/nix/store/38kz148d7anxsqcchlqmqjcb4mi34158-libsmbios-2.4.2/sbin/smbios-lcd-brightness: interpreter directive changed from "/usr/bin/python3" to "/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/bin/python3"
/nix/store/38kz148d7anxsqcchlqmqjcb4mi34158-libsmbios-2.4.2/sbin/smbios-battery-ctl: interpreter directive changed from "/usr/bin/python3" to "/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/bin/python3"
/nix/store/38kz148d7anxsqcchlqmqjcb4mi34158-libsmbios-2.4.2/sbin/smbios-keyboard-ctl: interpreter directive changed from "/usr/bin/python3" to "/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/bin/python3"
checking for references to /build in /nix/store/38kz148d7anxsqcchlqmqjcb4mi34158-libsmbios-2.4.2...
moving /nix/store/38kz148d7anxsqcchlqmqjcb4mi34158-libsmbios-2.4.2/sbin/* to /nix/store/38kz148d7anxsqcchlqmqjcb4mi34158-libsmbios-2.4.2/bin
/nix/store/38kz148d7anxsqcchlqmqjcb4mi34158-libsmbios-2.4.2
```
