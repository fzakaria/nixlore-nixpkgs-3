From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] VLC wants a newer version of libdvdnav
Date: Thu, 19 Mar 2015 14:33:42 +0000
Message-ID: <6886.c83610621@nixpkgs.nixlore.dev>
In-Reply-To: <6886@nixpkgs.nixlore.dev>
References: <6886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6886#issuecomment-83610621
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a mplayer user so I'd like a bit of advice.

The version of mplayer in nixpkgs is 1.1.1, which is a bit old.  The mplayer website recommends using the nightly snapshots, which apparently we used to do.  Are there any downsides to going this route?  If we go to a snapshot and I still have to patch mplayer (for libdvdnav and libdvdread updates), at least it'll be easy to send those patches upstream.

/cc maintainer @edolstra
