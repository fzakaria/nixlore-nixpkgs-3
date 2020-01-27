From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mopidy-mpris: init at 3.0.1 mopidy-somafm: init at 2.0.0 mopidy-youtube: 2.0.2 -> 3.0 mopidy-gmusic: 3.0.0 -> 4.0.0
Date: Mon, 27 Jan 2020 09:30:53 +0000
Message-ID: <78361.c578662591@nixpkgs.nixlore.dev>
In-Reply-To: <78361@nixpkgs.nixlore.dev>
References: <78361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78361#issuecomment-578662591
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, these are the mopidy plugins which I didn't update (except `mopidy-youtube` - I can't for the life of me figure out why that's not building) - a lot of them have actually become obsolete, in the sense that they do not support the latest (python3) version of mopidy (see https://mopidy.com/ext/). Should I just remove them or would you suggest another approach? Bearing in mind python2 is now officially considered EOL now
