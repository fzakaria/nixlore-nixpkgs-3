From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium versions that match `puppeteer` release versions.
Date: Wed, 15 Apr 2020 04:00:29 +0000
Message-ID: <71179.c613802701@nixpkgs.nixlore.dev>
In-Reply-To: <71179@nixpkgs.nixlore.dev>
References: <71179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71179#issuecomment-613802701
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's hard to imagine even one puppeteer-specific revision being built on hydra. (See current discussion of adding a second chromium version: #82443.) Is there a reasonable way to maintain packages in nixpkgs and build/cache them elsewhere? If not, would this be better maintained outside the tree?
