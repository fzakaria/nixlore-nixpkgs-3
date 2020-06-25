From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: extraConfig, allowing extra git configuration.
Date: Thu, 25 Jun 2020 17:07:15 +0000
Message-ID: <49569.c649706825@nixpkgs.nixlore.dev>
In-Reply-To: <49569@nixpkgs.nixlore.dev>
References: <49569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49569#issuecomment-649706825
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've moved to `builtins.fetchGit` and no longer need this feature (and it seems no one else needs it, either).
