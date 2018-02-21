From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mplayer no pulseaudio support available
Date: Wed, 21 Feb 2018 14:56:49 +0000
Message-ID: <35258.c367352517@nixpkgs.nixlore.dev>
In-Reply-To: <35258@nixpkgs.nixlore.dev>
References: <35258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35258#issuecomment-367352517
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I set it as you described, did a nixos-rebuild switch and  it also did not work, and didnt seem to rebuild or change mplayer  @jtojnar

Also I would think setting   pulseaudio = true; would set flags for pulseaudio in packages that have optional support for it.
