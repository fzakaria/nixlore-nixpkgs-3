From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.bustle: fix building on Hydra
Date: Mon, 27 Jan 2020 01:29:06 +0000
Message-ID: <78559.c578565649@nixpkgs.nixlore.dev>
In-Reply-To: <78559@nixpkgs.nixlore.dev>
References: <78559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78559#issuecomment-578565649
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Updates to haskell packages should go to the `haskell-updates` branch (which is then eventually merged into master)

Should not it be okay to merge this to master and then possibly merge `master` to `haskell-updates` since this is just overrides change?
