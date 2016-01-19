From: "flosse" <flosse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libspnav: init at 0.2.3
Date: Tue, 19 Jan 2016 12:22:29 +0000
Message-ID: <12402.c172835833@nixpkgs.nixlore.dev>
In-Reply-To: <12402@nixpkgs.nixlore.dev>
References: <12402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12402#issuecomment-172835833
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz do you see any points that needs to be changed?

> I'd prefer splitting the cube example into a seperate derivation called spnav-cube-example referenced from all-packages.nix

That's what it was first but now I can't see any advantage anymore.  So are there any reasons why you want to maintain a separate derivation?
