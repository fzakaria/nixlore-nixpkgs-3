From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rPackages.MASS: download error
Date: Tue, 24 Nov 2015 09:08:47 +0000
Message-ID: <11230.c159202521@nixpkgs.nixlore.dev>
In-Reply-To: <11230@nixpkgs.nixlore.dev>
References: <11230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11230#issuecomment-159202521
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream edits and removes published versions of R modules at will, so it's near impossible to provide a stable release of R unless we mirror all source tarballs. I suppose this means that we _must_ update `pkgs/development/r-modules` in our release branches, because otherwise they just won't build after a couple of weeks.
