From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Something happened to some part of font rendering on 17.09
Date: Wed, 08 Nov 2017 12:12:00 +0000
Message-ID: <31294.c342799662@nixpkgs.nixlore.dev>
In-Reply-To: <31294@nixpkgs.nixlore.dev>
References: <31294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31294#issuecomment-342799662
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

N.B. There is no indication that this is caused by freetype or fontconfig changes, although it's interesting how Iosevka managed to become unusable in XTerm but still be usable in e.g. Konsole. One surprising change I've noticed is that they have renamed `*.ttf` files to `*.ttc`, an extension I have never seen before.
