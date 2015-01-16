From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add haskellngPackages.cabal2nix missing dependencies
Date: Fri, 16 Jan 2015 08:41:50 +0000
Message-ID: <5800.c70223526@nixpkgs.nixlore.dev>
In-Reply-To: <5800@nixpkgs.nixlore.dev>
References: <5800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5800#issuecomment-70223526
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, thank you for catching that! I bumped the `rev` and `sha256` attributes but forgot to re-generate the expression to account for the new dependencies. I suppose I'll have to find some way to automate this update process.
