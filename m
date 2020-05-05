From: "jkachmar" <jkachmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python37Packages.tensorflow.x86_64-darwin fails to build
Date: Tue, 05 May 2020 17:42:25 +0000
Message-ID: <86968.c624204644@nixpkgs.nixlore.dev>
In-Reply-To: <86968@nixpkgs.nixlore.dev>
References: <86968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86968#issuecomment-624204644
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't seem to add labels here, but this is a macOS/darwin-specific bug.

When I asked on the IRC, @LnL7 said:
> hmm, I think we only have en_US.UTF-8 available in the build

...which would certainly explain these sorts of failures, but I'm not really sure how to translate that into something actionable in a PR.
