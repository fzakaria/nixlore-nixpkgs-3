From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add haskell-ide-engine.
Date: Thu, 18 Jan 2018 16:21:52 +0000
Message-ID: <32947.c358698895@nixpkgs.nixlore.dev>
In-Reply-To: <32947@nixpkgs.nixlore.dev>
References: <32947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32947#issuecomment-358698895
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy, according to https://hydra.nixos.org/job/nixpkgs/haskell-updates/haskellPackages.haskell-ide-engine.x86_64-linux/all, the package hasn't seen a successful build yet, apparently because the test suite assumes network access. Would you mind taking a look at that issue?
