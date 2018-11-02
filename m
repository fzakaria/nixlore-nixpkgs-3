From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Fri, 02 Nov 2018 18:51:21 +0000
Message-ID: <48637.c435474791@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#issuecomment-435474791
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48637&attempt_id=16ea751a-dfdd-4b92-bbc8-9e82a5589134)

Attempted: bamf, elementary.contractor, elementary.elementary-camera, elementary.elementary-photos, elementary.elementary-terminal, elementary.gala, elementary.switchboard-plug-onlineaccounts, elementary.wingpanel, elementary.wingpanel-indicator-notifications, faba-icon-theme

Partial log (click to expand)
```
cannot build derivation '/nix/store/608nmk23v2wxhqgh91m98qakl9qj3pxv-zenity-3.28.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3n2w6qnh92p4y7phynjxjnpmkcjq5b2l-elementary-settings-daemon-3.28.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/l8yx1l5q41vk9vd9sval0l0cnbq6i9rq-mutter-3.28.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9ayx7qr2d5k816pmh1kx6gkhr8hfsli3-webkitgtk-2.20.5.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/glrglywv4q05phnqi26kqzbbg9mc7vlj-elementary-photos-2.6.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/hc26pj16an37a5ssac67inbl2yq1n2k9-gala-2018-10-25.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/d1wx9pcdzcbf75if2am77x6nq44nmgql-switchboard-plug-onlineaccounts-2.0.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/mhp2pnanv3w1g4w7j9vkv9k7mk7hw8dr-wingpanel-2018-10-27.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/3nw20rij1gvj14n8xxwbsapc639k3sib-wingpanel-indicator-notifications-2.1.2.drv': 2 dependencies couldn't be built
error: build of '/nix/store/3nw20rij1gvj14n8xxwbsapc639k3sib-wingpanel-indicator-notifications-2.1.2.drv', '/nix/store/ax1fifwg0lhlgnglii19l213xwmazivh-elementary-terminal-5.3.2.drv', '/nix/store/d1wx9pcdzcbf75if2am77x6nq44nmgql-switchboard-plug-onlineaccounts-2.0.1.drv', '/nix/store/glrglywv4q05phnqi26kqzbbg9mc7vlj-elementary-photos-2.6.1.drv', '/nix/store/hc26pj16an37a5ssac67inbl2yq1n2k9-gala-2018-10-25.drv', '/nix/store/iasla3mjxicnvc0r19v94ryks8n3r1ng-elementary-camera-1.0.2.drv', '/nix/store/mhp2pnanv3w1g4w7j9vkv9k7mk7hw8dr-wingpanel-2018-10-27.drv' failed
```
