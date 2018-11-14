From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup.sh: avoid running the same hook twice
Date: Wed, 14 Nov 2018 03:23:51 +0000
Message-ID: <49552.c438524235@nixpkgs.nixlore.dev>
In-Reply-To: <49552@nixpkgs.nixlore.dev>
References: <49552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49552#issuecomment-438524235
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout  I don't think this will fix your issue. The main Haskell issue was fixed in https://github.com/NixOS/nixpkgs/commit/f3758258b8895508475caf83e92bfb236a27ceb9. I would make sure your nixpkgs version is correct and all of your channels are up to date.
