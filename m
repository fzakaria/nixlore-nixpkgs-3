From: "krackout" <krackout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sound broken in Firefox 72 (ALSA)
Date: Sun, 18 Oct 2020 16:10:13 +0000
Message-ID: <79310.c711261804@nixpkgs.nixlore.dev>
In-Reply-To: <79310@nixpkgs.nixlore.dev>
References: <79310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79310#issuecomment-711261804
X-GitHub-Login: krackout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is indeed a deliberate change (not a bug to be resolved unfortunately) in Firefox, the hardcoded requirement for Pulse. Yet Mozilla has (had at least) left the the ability to compile using alsa support, albeit without some new sound features. Firefox from Nix packages still had sound support on alsa until v70 if I recall well. But now it doesn't, even with `--enable-alsa`.
