From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Fri, 02 Nov 2018 17:21:36 +0000
Message-ID: <48637.c435450503@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#issuecomment-435450503
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48637&attempt_id=c0a24ba4-feb7-406e-8463-cc14d13a4f8b)

Attempted: bamf, elementary.contractor, elementary.elementary-camera, elementary.elementary-photos, elementary.elementary-terminal, elementary.gala, elementary.switchboard-plug-onlineaccounts, elementary.wingpanel, elementary.wingpanel-indicator-notifications, faba-icon-theme

Partial log (click to expand)
```
post-installation fixup
/nix/store/nd50mcdl59j2bi1y160ss1w2y83mr0fr-wingpanel-2018-10-27
shrinking RPATHs of ELF executables and libraries in /nix/store/yvvda4djkkayxp995gqpax133v15n4sw-wingpanel-indicator-notifications-2.1.2
/nix/store/yvvda4djkkayxp995gqpax133v15n4sw-wingpanel-indicator-notifications-2.1.2
shrinking /nix/store/yvvda4djkkayxp995gqpax133v15n4sw-wingpanel-indicator-notifications-2.1.2/lib/wingpanel/libnotifications.so
/nix/store/i6lbhq54p8dirjjh10hdlg0j425p0c4r-faba-icon-theme-4.3
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yvvda4djkkayxp995gqpax133v15n4sw-wingpanel-indicator-notifications-2.1.2/lib
patching script interpreter paths in /nix/store/yvvda4djkkayxp995gqpax133v15n4sw-wingpanel-indicator-notifications-2.1.2
checking for references to /build in /nix/store/yvvda4djkkayxp995gqpax133v15n4sw-wingpanel-indicator-notifications-2.1.2...
```
