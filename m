From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vacuum-graphviz does not expose necessary runtime deps
Date: Sat, 25 Oct 2014 13:25:44 +0000
Message-ID: <3957.c60482825@nixpkgs.nixlore.dev>
In-Reply-To: <3957@nixpkgs.nixlore.dev>
References: <3957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3957#issuecomment-60482825
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what to do about this issue. On one hand, it would be nice to improve the situation in some way -- although I'm not sure how. We could add `pkgs.graphviz` to `propagatedUserEnvPkgs` in `haskellPackages.graphviz`, I suppose. At the same time, it feels like the current state of affairs is "good enough", i.e. I don't consider the fact that `dot` needs to be installed separately a bona fide  bug. My preferred solution would be to leave things as they are. Any other opinions?
