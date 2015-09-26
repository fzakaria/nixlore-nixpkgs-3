From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpd on darwin
Date: Sat, 26 Sep 2015 01:27:34 +0000
Message-ID: <8891.c143389040@nixpkgs.nixlore.dev>
In-Reply-To: <8891@nixpkgs.nixlore.dev>
References: <8891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8891#issuecomment-143389040
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, according to https://github.com/jackaudio/jack2/issues/29, jack must be built with `xcodebuild` on osx, which we can't do at the moment. @copumpkin and @pikajude were looking into a replacement a long time ago but IIRC it turned out to be very difficult..
