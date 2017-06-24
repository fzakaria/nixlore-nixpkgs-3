From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mopidy-iris: init at 3.0.0
Date: Sat, 24 Jun 2017 22:10:12 +0000
Message-ID: <26518.c310868815@nixpkgs.nixlore.dev>
In-Reply-To: <26518@nixpkgs.nixlore.dev>
References: <26518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26518#issuecomment-310868815
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened pull requests for all related packages and will rebase once they get merged, maybe this will fix the extra-long travis build. ~~There seem to be a clash in `requests` version somewhere, though. I does not build on my machine once I change `requests2` in `spotipy` to `requests`. `master` build does not allow `requests2` to be used, as it's deprecated.~~ This was due to my local fork being based on `17.03`
