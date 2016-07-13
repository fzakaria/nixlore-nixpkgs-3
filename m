From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Emacs configuration
Date: Wed, 13 Jul 2016 21:42:26 +0000
Message-ID: <13217.c232495650@nixpkgs.nixlore.dev>
In-Reply-To: <13217@nixpkgs.nixlore.dev>
References: <13217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13217#issuecomment-232495650
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siddharthist nixos-unstable channel is the latest version of nixpkgs master branch which builds and passes the NixOS release tests. I think this channel has been blocked for a couple weeks now. So the emacs service from #16356 is not yet in nixos-unstable. You could either wait, or put a git clone of nixpkgs master in your `NIX_PATH`.

@DamienCassou I made a small change to the wiki page, and also translated it back to `emacs.xml`. I think it could be more or less ready for inclusion.
