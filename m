From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sndio init and add support
Date: Tue, 16 Apr 2019 00:10:05 +0000
Message-ID: <59652.c483463185@nixpkgs.nixlore.dev>
In-Reply-To: <59652@nixpkgs.nixlore.dev>
References: <59652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59652#issuecomment-483463185
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### mpd maintainers
@astsmtl @fuuzetsu @ehmry @fpletz: Since the mpd package seems to have a "turn on all the features" philosophy, I just followed that and turned on sndio by default as well. I can obviously change that, if you disagree with that.

##### mpv maintainers
@AndersonTorres @fuuzetsu @fpletz: Unlike mpd, mpv seems more conservative in what is on by default, so I choose to leave sndioSupport false, by default.

##### cmus maintainer
@oxij: You had this as a TODO, from when you rewrote this at the end of 2015. It's here now! :D
