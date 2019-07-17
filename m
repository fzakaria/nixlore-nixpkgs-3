From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nxengine-evo: init at 2.6.4
Date: Wed, 17 Jul 2019 01:52:43 +0000
Message-ID: <64408.c512068847@nixpkgs.nixlore.dev>
In-Reply-To: <64408@nixpkgs.nixlore.dev>
References: <64408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64408#issuecomment-512068847
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@scubed2 I was referring to using `fetchpatch` so we directly reference the patch upstream instead of keeping a local copy in `nixpkgs`. If you want to update your PR to use `fetchpatch` we can merge now, or if there is no rush just wait for the next release and update.
