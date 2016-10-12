From: "dipinhora" <dipinhora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: add darwin support
Date: Wed, 12 Oct 2016 17:02:08 +0000
Message-ID: <19402.c253273980@nixpkgs.nixlore.dev>
In-Reply-To: <19402@nixpkgs.nixlore.dev>
References: <19402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19402#issuecomment-253273980
X-GitHub-Login: dipinhora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It worked for me on an OS X 10.10.5 machine. Not sure why I don't see the same error as @LnL7  but I built using the following command after cherry-picking the fix onto the current master: `NIX_PATH=nixpkgs=/Users/dipinhora/nixpkgs/ nix-shell --pure --keep-failed  -p vagrant`

In case it helps, the output of `env VAGRANT_DEBUG_LAUNCHER=1 vagrant --help` can be found at: https://gist.github.com/dipinhora/4e898968b20e1155fcc78867131d68c1
