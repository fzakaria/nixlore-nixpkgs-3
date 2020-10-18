From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sound broken in Firefox 72 (ALSA)
Date: Sun, 18 Oct 2020 16:00:37 +0000
Message-ID: <79310.c711253564@nixpkgs.nixlore.dev>
In-Reply-To: <79310@nixpkgs.nixlore.dev>
References: <79310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79310#issuecomment-711253564
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some googling around says that apparently Firefox has required Pulseaudio since release 52, see [release notes](https://www.mozilla.org/en-US/firefox/52.0/releasenotes/).

That's evidently false, since it was working for people here with 68ESR and up to version 71, but if they haven't revised that decision, this might just be an upstream bug, which they might not intend to resolve.
