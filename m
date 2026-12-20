From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.20.31 -> 9.20.32
Date: Sun, 20 Dec 2026 23:28:56 +0000
Message-ID: <605114.r6433160055@nixpkgs.nixlore.dev>
In-Reply-To: <605114@nixpkgs.nixlore.dev>
References: <605114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605114#pullrequestreview-6433160055
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested manually, looks good, and:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 605114 --additional-package nixosTests.bind`
Commit: `12e4479f939ba73237e297090e08d47d12b04380`

---
### `x86_64-linux`

  ⏩ 1 package blacklisted:

- tests.nixos-functions.nixos-test

  ✅ 3 tests built:

- nixosTests.bind
- nixosTests.simple-container
- nixosTests.simple-vm

  ✅ 62 packages built:

- acme-sh
- asn
- autofs5
- bash-snippets
- bind (dnsutils, host)
- bulky
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- cinnamon-session
- clockenstein
- dig
- dwm-status
- freeipa
- hw-probe
- hypnotix
- inxi
- lbd
- librenms
- monitoring-plugins
- nagiosPlugins.check_ssl_cert
- nagiosPlugins.check_wmi_plus
- nemo
- nemo-fileroller
- nemo-preview
- nemo-python
- nemo-with-extensions
- nsdiff (perl5Packages.nsdiff, perlPackages.nsdiff)
- pihole
- pihole-web
- pix
- python313Packages.pydig
- python313Packages.python-xapp
- python313Packages.sss
- python314Packages.pydig
- python314Packages.python-xapp
- python314Packages.sss
- sssd
- sticky
- superlight
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- testssl
- themechanger
- timeshift
- timeshift-minimal
- timeshift-unwrapped
- twa
- unfold
- velocitty
- warpinator
- wsl-vpnkit
- xapp
- xapp-thumbnailers
- xdg-desktop-portal-xapp
- xed-editor
- xepub
- xfce4-settings
- xreader
- xviewer

Reviewed-by: bartoostveen <bartoostveen@users.noreply.github.com>
