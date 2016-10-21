From: "mrobbetts" <mrobbetts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build kernel-4.7.7
Date: Fri, 21 Oct 2016 01:41:29 +0000
Message-ID: <19698.c255272891@nixpkgs.nixlore.dev>
In-Reply-To: <19698@nixpkgs.nixlore.dev>
References: <19698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19698#issuecomment-255272891
X-GitHub-Login: mrobbetts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm, ah, that all makes sense. I will probably change my configuration when I get a minute.

Also, thanks for pushing the update. Unfortunately, I'm still getting the same failure with it :/

(also: disabling grsecurity and hitting rebuild really _does_ seem to work on my machine -- the build hasn't finished yet, as with you, but it has progressed way beyond the usual point of failure)
