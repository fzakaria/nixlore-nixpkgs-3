From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Git tags for NixOS releases
Date: Wed, 30 Sep 2015 22:39:38 +0000
Message-ID: <9009.c144565467@nixpkgs.nixlore.dev>
In-Reply-To: <9009@nixpkgs.nixlore.dev>
References: <9009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9009#issuecomment-144565467
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, the current `15.09` tag isn't visible from `master`, i.e. `git describe` gives no useful result on the `master` branch. This would be better if we'd tag the branching point, as described in https://github.com/NixOS/nixpkgs/commit/f8785253d76b2d8f7d984dde4245e4813e7f1057#commitcomment-13044824.
