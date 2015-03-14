From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add service: mpdscribble
Date: Sat, 14 Mar 2015 22:04:58 +0000
Message-ID: <6806.c80740830@nixpkgs.nixlore.dev>
In-Reply-To: <6806@nixpkgs.nixlore.dev>
References: <6806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6806#issuecomment-80740830
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I think this makes more sense as a systemd user service, at least unless you implement something more robust wrt. passwords. MD5 sums are probably too easy to crack to offer any real protection. Even if you can't crack the MD5, you can scrobble on the user's behalf. Of course, if the warning is strong enough, I suppose users can make up their own minds about how important they feel their last.fm account password is (or the ability to scrobble to that account).
