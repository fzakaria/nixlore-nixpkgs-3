From: "samhug" <samhug@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.coc-rust-analyzer: init at 2020-04-24
Date: Sun, 26 Apr 2020 18:57:51 +0000
Message-ID: <86044.c619605688@nixpkgs.nixlore.dev>
In-Reply-To: <86044@nixpkgs.nixlore.dev>
References: <86044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86044#issuecomment-619605688
X-GitHub-Login: samhug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm Thanks for taking a look at this. Sorry, I should've caught that failure earlier.

I'm not very familiar with nodePackages so I'm not sure how to resolve that failure.
I've dropped the commit containing my initial run of `node-packages/generate.sh` which bumped all the versions and instead only included the commit with the subsequent run that added `nodePackages.coc-rust-analyzer`.

This reduces the scope of the PR and nixpkgs-review passes now. I'm not sure what the policy or best-practice is regarding nodePackages additions and version bumps though.
