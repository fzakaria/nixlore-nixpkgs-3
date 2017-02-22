From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Booting new installation fails
Date: Wed, 22 Feb 2017 10:47:56 +0000
Message-ID: <23050.c281634429@nixpkgs.nixlore.dev>
In-Reply-To: <23050@nixpkgs.nixlore.dev>
References: <23050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23050#issuecomment-281634429
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay this is funny now: as I wrote above, I managed to boot with the `nofail` option suggested by @Mic92 . I then mounted `/dev/sda1` manually to `/boot` and `nixos-rebuild switch`ed. Now, everything just works.

I guess I will close this therefor.
