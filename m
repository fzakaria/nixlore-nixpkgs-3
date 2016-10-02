From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Bundler env bins
Date: Sun, 02 Oct 2016 22:55:35 +0000
Message-ID: <19180.c251002009@nixpkgs.nixlore.dev>
In-Reply-To: <19180@nixpkgs.nixlore.dev>
References: <19180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19180#issuecomment-251002009
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/cc @manveru 

It's not passing the nox-review yet. There is also another simplification I want to make: add an optional `gemdir = ./.;` attribute that gives a lookup path for the Gemfile, Gemfile.lock and gemset.nix.
