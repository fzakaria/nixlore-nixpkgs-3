From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] [WIP] Nix Java/Maven environment
Date: Wed, 02 Mar 2016 02:07:32 +0000
Message-ID: <12770.c191018788@nixpkgs.nixlore.dev>
In-Reply-To: <12770@nixpkgs.nixlore.dev>
References: <12770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12770#issuecomment-191018788
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus Interesting, I'm working on tooling to build leiningen projects with nix. I'll be sure to take some time out to review your take on mvn in depth. One question from reading your description: If you're going for bootstrapping, is it necessary to do binary bootstrapping in case of circular deps? Couldn't you maybe put the source-path of the dependency onto the compile - class-path of the target?
