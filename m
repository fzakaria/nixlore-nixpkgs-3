From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (Some?) KDE apps not usable outside of full kde install
Date: Sun, 27 Sep 2015 12:19:37 +0000
Message-ID: <9680.c143546340@nixpkgs.nixlore.dev>
In-Reply-To: <9680@nixpkgs.nixlore.dev>
References: <9680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9680#issuecomment-143546340
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jraygauthier My plan is the same as everything else: make it a built time dependency. If it's built into the Sycoca database, it should be launchable on-demand. Of course, this won't help KDE 4 at all.
