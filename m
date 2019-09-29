From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Matomo (module, package) updates
Date: Sun, 29 Sep 2019 20:36:44 +0000
Message-ID: <69342.c536338879@nixpkgs.nixlore.dev>
In-Reply-To: <69342@nixpkgs.nixlore.dev>
References: <69342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69342#issuecomment-536338879
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@florianjacob good point about version... Normally you'd add a package like that to avoid recompiling something heavy (yay binary caches!) but `matomo` is purely script so there isn't any real savings... The argument for is ease of use, but with proper (and visible) documentation it's fairly easy to get an updated version as mentioned. I'll defer to someone else on if the new package commit should be include or not.
