From: "thomastjeffery" <thomastjeffery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to install/use a specific package version?
Date: Wed, 27 Sep 2017 06:30:53 +0000
Message-ID: <9682.c332422585@nixpkgs.nixlore.dev>
In-Reply-To: <9682@nixpkgs.nixlore.dev>
References: <9682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9682#issuecomment-332422585
X-GitHub-Login: thomastjeffery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My mistake.

From my understanding, though, channels simply represent nixpkgs git branches. I suppose pinning, then, is more like git tags. Thanks for the explanation.

> Channels is orthogonal and probably a mistake and should be removed.

That's an interesting point, but since, as you said, channels *are* orthogonal, it would probably be best to have that discussion elsewhere.

Still, that doesn't change the limitations I mentioned, or the current situation with package names sometimes containing versions.
