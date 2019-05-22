From: "livnev" <livnev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 19.03 dmenu / libX11 segfault regression
Date: Wed, 22 May 2019 12:35:49 +0000
Message-ID: <59625.c494783429@nixpkgs.nixlore.dev>
In-Reply-To: <59625@nixpkgs.nixlore.dev>
References: <59625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59625#issuecomment-494783429
X-GitHub-Login: livnev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hlandau This is an issue related to input methods, possibly `ibus-anthy` (are you using that?). See [here](http://lists.suckless.org/dev/1902/33294.html) for the upstream bug report discussion.
