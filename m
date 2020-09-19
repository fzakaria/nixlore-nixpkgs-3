From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: add liquid rescale build option
Date: Sat, 19 Sep 2020 07:05:22 +0000
Message-ID: <83149.c695175789@nixpkgs.nixlore.dev>
In-Reply-To: <83149@nixpkgs.nixlore.dev>
References: <83149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83149#issuecomment-695175789
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right, I can definitely remove the --yes part. I ran into this as a feature that I wanted when running imagemagick. Maybe this is easy thing to add in via an overlay? On gentoo, I enabled this with a useflag. Nix doesn't look like it has an equivalent to useflags, though. In any case, it seems worthwhile to take note of it somewhere in case someone else runs into this problem.
