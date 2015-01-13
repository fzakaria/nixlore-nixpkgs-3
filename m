From: "michelk" <michelk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: overall update
Date: Tue, 13 Jan 2015 14:00:40 +0000
Message-ID: <5727.c69747443@nixpkgs.nixlore.dev>
In-Reply-To: <5727@nixpkgs.nixlore.dev>
References: <5727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5727#issuecomment-69747443
X-GitHub-Login: michelk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we have a policy how to update r-packages? How is your workflow of doing so?
1. Run `Rscript generate-cran-packages.R > cran-packages.nix` 
2. Test build on  http://hydra.cryp.to/jobset/nixpkgs/r-packages
3. Adjust `default.nix` and patches according to `cran-packages.nix`. Have you any tools for this?

So what should I do, if I want to update r-packages. (2.) is currently not available to me. Should I make a pull request to https://github.com/peti/nixpkgs/tree/r-updates?
