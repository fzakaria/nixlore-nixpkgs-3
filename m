From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sphinxcontrib-devhelp: init at 1.0.1
Date: Mon, 21 Oct 2019 23:39:44 +0000
Message-ID: <71593.c544752430@nixpkgs.nixlore.dev>
In-Reply-To: <71593@nixpkgs.nixlore.dev>
References: <71593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71593#issuecomment-544752430
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I deactivated the tests as they depend on sphinx. I'm pretty new to Nix, but in BitBake i would have made dependencies on the build stages on the packages (so sphinx would be built in between build of the sphinxcontrib-packages and test of the sphinxcontrib-packages). Any way to express this in Nix?
