From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs fonts broken
Date: Wed, 11 Mar 2020 19:48:36 +0000
Message-ID: <82306.c597833672@nixpkgs.nixlore.dev>
In-Reply-To: <82306@nixpkgs.nixlore.dev>
References: <82306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82306#issuecomment-597833672
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm.. I got this fixed by upgrading my system.

For what it's worth, some possible reason why this happened:

I tried to upgrade my system to a newer version and configuration that had nonfree Symbola removed. This upgrade failed because some packages failed to build. But *maybe* the font cache was somehow mutated already? Now that I removed the packages that failed to build and completed the system upgrade, everything worked. But it seems weird if an unsuccessful switch messes the font cache. So cannot say if this is the reason. If so, it sounds a bit worrying. I'll close this anyway now that the font is working for me.
