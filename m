From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Generate Hackage/LTS nix expressions on the fly rather than have them in the repo
Date: Thu, 30 Jun 2016 15:17:32 +0000
Message-ID: <16130.c229691307@nixpkgs.nixlore.dev>
In-Reply-To: <16130@nixpkgs.nixlore.dev>
References: <16130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16130#issuecomment-229691307
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

would that mean changing [this line](https://github.com/NixOS/hydra/blob/master/src/hydra-eval-jobs/hydra-eval-jobs.cc#L250) would "fix" this issue? i guess it is there for a reason, but maybe it is time to reconsider it (@edolstra)
