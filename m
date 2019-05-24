From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby: --disable-rubygems for baseruby
Date: Fri, 24 May 2019 13:52:16 +0000
Message-ID: <61684.c495638249@nixpkgs.nixlore.dev>
In-Reply-To: <61684@nixpkgs.nixlore.dev>
References: <61684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61684#issuecomment-495638249
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes me think, my initial testing (never shared here) with nix-shell failed because I had a `bundler` from a `bundlerApp`, *hue-cli*. This is not limited to that app, see `nix-locate -1 --at-root --regex '/bin/bundler?'`.

Just saying in case it is related or relevant to the current issue with the bundler executable being overriden.
