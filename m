From: "Shou" <Shou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkchromecast: init at 0.3.8.1
Date: Mon, 25 Mar 2019 08:36:06 +0000
Message-ID: <57033.c476100708@nixpkgs.nixlore.dev>
In-Reply-To: <57033@nixpkgs.nixlore.dev>
References: <57033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57033#issuecomment-476100708
X-GitHub-Login: Shou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do we version/name a package based on a master branch? Do we add it to `all-packages.nix` as `mkchromecastMaster` and pin it against the specific commit master is at now? Edit: looks like that's the general behaviour based on some other packages' Nix derivations.

We could also mimic other packages by adding a `master.nix`, beside the stable release, but I do agree that we need to package `master` somehow because it's been a while since `mkchromecast` made a release.
