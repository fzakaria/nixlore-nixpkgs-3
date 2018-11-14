From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: 6.1 -> 6.1-20181027
Date: Wed, 14 Nov 2018 14:16:23 +0000
Message-ID: <49859.c438676296@nixpkgs.nixlore.dev>
In-Reply-To: <49859@nixpkgs.nixlore.dev>
References: <49859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49859#issuecomment-438676296
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I personally prefer (and have been using in ALLVM) the simplicity of using ncurses devel snapshots. FWIW there's a new version (the changes are particularly minor: https://invisible-island.net/ncurses/NEWS.html#index-t20181110 ).

I think this is different than the usual "developer snapshot" in that:
* Developer seems to take them more seriously: snapshots are official and are given proper changelogs.
* ncurses developer isn't some random person pushing "testing CI" commits to github (although everyone knows CI never works on your first try no matter how careful you are ;))

Personally I think these are safer than many official releases for other projects, but this project is both critical for basic usability and used directly or transitively by basically everything, so maybe that's just the higher baseline professionalism expected from such a project. I certainly appreciate and approve of being conservative here, just where to draw the line seems less clear.  If nothing else we can't be updating weekly or we'd never get anything done other than rebuilding last week's upgrade just in time to start building it all again :P.
