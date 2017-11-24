From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Load libinput xorg config correctly
Date: Fri, 24 Nov 2017 01:44:51 +0000
Message-ID: <31995.r78817165@nixpkgs.nixlore.dev>
In-Reply-To: <31995@nixpkgs.nixlore.dev>
References: <31995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31995#pullrequestreview-78817165
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've confirmed that this change has no negatively effects on KDE.

`40-libinput.conf` installed here successfully overrides `10-evdev.conf` installed in `services/x11/xserver.nix` so the latter does not have to be disabled, even though it's redundant.

Reviewed-by: orivej <orivej@users.noreply.github.com>
