From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rxvt_unicode.terminfo broken
Date: Wed, 08 Mar 2017 08:39:14 +0000
Message-ID: <23402.c284980534@nixpkgs.nixlore.dev>
In-Reply-To: <23402@nixpkgs.nixlore.dev>
References: <23402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23402#issuecomment-284980534
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this issue myself.

Check that...
 - The terminfo definition is linked into `/run/current-system/sw/share/terminfo/r` correctly
 - `$TERMINFO_DIRS` includes said directory.
