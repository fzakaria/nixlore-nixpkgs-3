From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Wine series3
Date: Wed, 16 Oct 2019 07:34:02 +0000
Message-ID: <71216.c542565446@nixpkgs.nixlore.dev>
In-Reply-To: <71216@nixpkgs.nixlore.dev>
References: <71216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71216#issuecomment-542565446
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> in my opinion it is known that wine doesn't always work and can break certain applications from version to version. Unless we get more reports that things don't work, how about just keeping version 3 outside of Nixpkgs?

@FRidh sorry, I'm confused. What do you mean by keeping it out of nixpkgs? wine used to be series 3 for long time, but was updated to wine 4 somewhere in 19.03 iirc; which magically started breaking infrastructure built on top of nixpkgs.

We can already choose different "versions" of wine, by setting the `wine.release` option to `stable` or `unstable`; all this does is add `series3` in addition. It doesn't even change the defaults.
