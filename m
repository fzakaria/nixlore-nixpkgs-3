From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-googlecloudprint: init at 20160502
Date: Sun, 07 Oct 2018 13:18:37 +0000
Message-ID: <48002.c427652890@nixpkgs.nixlore.dev>
In-Reply-To: <48002@nixpkgs.nixlore.dev>
References: <48002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48002#issuecomment-427652890
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48002&attempt_id=3aa4ca5c-82aa-4c90-bdfb-3695a2df8b6f)

Attempted: cups-googlecloudprint

Partial log (click to expand)
```
/nix/store/rjsmphnh3i847anzr8djhiyabzd2icpn-cups-googlecloudprint-20160502/share/cloudprint-cups/upgrade.py: interpreter directive changed from " /bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/rjsmphnh3i847anzr8djhiyabzd2icpn-cups-googlecloudprint-20160502/share/cloudprint-cups/refreshtokens.py: interpreter directive changed from " /bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/rjsmphnh3i847anzr8djhiyabzd2icpn-cups-googlecloudprint-20160502/share/cloudprint-cups/testing/listdrivefiles.py: interpreter directive changed from " /bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/rjsmphnh3i847anzr8djhiyabzd2icpn-cups-googlecloudprint-20160502/share/cloudprint-cups/testing/remove-test.sh: interpreter directive changed from " /bin/bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
/nix/store/rjsmphnh3i847anzr8djhiyabzd2icpn-cups-googlecloudprint-20160502/share/cloudprint-cups/testing/full-test.sh: interpreter directive changed from " /bin/bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
/nix/store/rjsmphnh3i847anzr8djhiyabzd2icpn-cups-googlecloudprint-20160502/share/cloudprint-cups/setupcloudprint.py: interpreter directive changed from " /bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/rjsmphnh3i847anzr8djhiyabzd2icpn-cups-googlecloudprint-20160502/share/cloudprint-cups/deleteaccount.py: interpreter directive changed from " /bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/rjsmphnh3i847anzr8djhiyabzd2icpn-cups-googlecloudprint-20160502/share/cloudprint-cups/dynamicppd.py: interpreter directive changed from " /bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/rjsmphnh3i847anzr8djhiyabzd2icpn-cups-googlecloudprint-20160502...
/nix/store/rjsmphnh3i847anzr8djhiyabzd2icpn-cups-googlecloudprint-20160502
```
