From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: riot-desktop starts and just displays "Riot is misconfigured"
Date: Fri, 12 Jul 2019 19:29:58 +0000
Message-ID: <64543.c511006319@nixpkgs.nixlore.dev>
In-Reply-To: <64543@nixpkgs.nixlore.dev>
References: <64543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64543#issuecomment-511006319
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to patch this in nixpkgs proper and go ahead and start updating to the latest riot-desktop release (1.3.0 is at rc2 so I figured I'd get ready for 1.3.0's release)... but I have no idea what is going on with this package definition, in particular, the fact that it seems to ship its own copy? variant? of `yarn2nix`. And the docs in the riot-desktop.nix comments are insufficient to complete this update, so we may need to wait for @pacien to weigh in.
