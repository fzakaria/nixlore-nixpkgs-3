From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-googlecloudprint: init at 20160502
Date: Sun, 07 Oct 2018 14:17:47 +0000
Message-ID: <48002.c427656866@nixpkgs.nixlore.dev>
In-Reply-To: <48002@nixpkgs.nixlore.dev>
References: <48002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48002#issuecomment-427656866
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48002&attempt_id=5531ad1c-4e5b-4051-9b11-8b9fb9ab9331)

Attempted: cups-googlecloudprint

Partial log (click to expand)
```
/nix/store/rjsmphnh3i847anzr8djhiyabzd2icpn-cups-googlecloudprint-20160502/share/cloudprint-cups/deleteaccount.py: interpreter directive changed from " /bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/rjsmphnh3i847anzr8djhiyabzd2icpn-cups-googlecloudprint-20160502/share/cloudprint-cups/dynamicppd.py: interpreter directive changed from " /bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/rjsmphnh3i847anzr8djhiyabzd2icpn-cups-googlecloudprint-20160502/share/cloudprint-cups/testing/remove-test.sh: interpreter directive changed from " /bin/bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
/nix/store/rjsmphnh3i847anzr8djhiyabzd2icpn-cups-googlecloudprint-20160502/share/cloudprint-cups/testing/full-test.sh: interpreter directive changed from " /bin/bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
/nix/store/rjsmphnh3i847anzr8djhiyabzd2icpn-cups-googlecloudprint-20160502/share/cloudprint-cups/testing/listdrivefiles.py: interpreter directive changed from " /bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/rjsmphnh3i847anzr8djhiyabzd2icpn-cups-googlecloudprint-20160502/share/cloudprint-cups/backend.py: interpreter directive changed from " /bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/rjsmphnh3i847anzr8djhiyabzd2icpn-cups-googlecloudprint-20160502/lib/cups/driver/.cupscloudprint-wrapped: interpreter directive changed from " /bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/rjsmphnh3i847anzr8djhiyabzd2icpn-cups-googlecloudprint-20160502/lib/cups/backend/.gcp-wrapped: interpreter directive changed from " /bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/rjsmphnh3i847anzr8djhiyabzd2icpn-cups-googlecloudprint-20160502...
/nix/store/rjsmphnh3i847anzr8djhiyabzd2icpn-cups-googlecloudprint-20160502
```
