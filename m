From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdr: revisited version of https://github.com/NixOS/nixpkgs/pull/32050
Date: Sat, 22 Dec 2018 22:15:38 +0000
Message-ID: <52686.c449600785@nixpkgs.nixlore.dev>
In-Reply-To: <52686@nixpkgs.nixlore.dev>
References: <52686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52686#issuecomment-449600785
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/var/lib/vdr is the place where vdr also stores recording timers in timer.conf and user settings in setup.conf . Vdr can also update channel names and add new channels in channels.conf . All other files are more or less static, but it is not possible to set different config paths . For more information following page gives an good overview http://vdr-wiki.de/wiki/index.php/Struktur .

I got this PR on my media PC perfectly running. The tmprule looks good.
