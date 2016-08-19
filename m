From: "nand0p" <nand0p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildbot9 and plugins
Date: Fri, 19 Aug 2016 16:35:39 +0000
Message-ID: <17699.c241067862@nixpkgs.nixlore.dev>
In-Reply-To: <17699@nixpkgs.nixlore.dev>
References: <17699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17699#issuecomment-241067862
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh now using `self.buildbot.override` to avoid multiple callPackage calls to buildbot/default.nix for different plugin configurations.  does this satisfy your earlier comment?
