From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Git-flow missing runtime dependencies git and getopt
Date: Wed, 03 May 2017 18:35:38 +0000
Message-ID: <25487.c298997889@nixpkgs.nixlore.dev>
In-Reply-To: <25487@nixpkgs.nixlore.dev>
References: <25487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25487#issuecomment-298997889
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm.. Perhaps this is just related to the fact that I'm using FHS user environment. It works in normal nix shell if I run `nix-shell -p gitAndTools.gitflow`.
