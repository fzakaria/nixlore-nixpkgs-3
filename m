From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_network-manager:_1.10.6_=E2=86=92_1.12.0?=
Date: Fri, 06 Jul 2018 11:45:50 +0000
Message-ID: <43087.c403010604@nixpkgs.nixlore.dev>
In-Reply-To: <43087@nixpkgs.nixlore.dev>
References: <43087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43087#issuecomment-403010604
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`services.xserver.desktopManager.gnome3.enable = true`,
this means `services.gnome3.gnome-keyring.enable` is set to `true`.
