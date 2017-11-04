From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] statsd: repackage with node2nix
Date: Sat, 04 Nov 2017 19:12:50 +0000
Message-ID: <31235.c341922538@nixpkgs.nixlore.dev>
In-Reply-To: <31235@nixpkgs.nixlore.dev>
References: <31235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31235#issuecomment-341922538
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@svanderburg ah, didn't know about the module, will test it tonight :-)
The package reference doesn't need to be updated, I aliased `nodePackages.statsd` to `statsd` in `all-packages.nix` for compliancy reasons.
