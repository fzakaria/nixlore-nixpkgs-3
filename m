From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sd-image: Fix Raspberry Pi 4 image builder
Date: Wed, 22 Apr 2020 11:13:26 +0000
Message-ID: <78090.c617712859@nixpkgs.nixlore.dev>
In-Reply-To: <78090@nixpkgs.nixlore.dev>
References: <78090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78090#issuecomment-617712859
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this just the installer image, so it won't affect running systems (i.e. `nixos-rebuild switch`). I also think that your suggestion about replacing the firmware partition on configuration change (though mine is on `/dev/mmcblk0p1`) is reasonable but not related to this PR. I'll hopefully get around to implementing that soon...
