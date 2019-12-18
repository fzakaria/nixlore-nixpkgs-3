From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Unbreak ghcide and bump haskell-lsp version
Date: Wed, 18 Dec 2019 10:47:04 +0000
Message-ID: <75449.c566979410@nixpkgs.nixlore.dev>
In-Reply-To: <75449@nixpkgs.nixlore.dev>
References: <75449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75449#issuecomment-566979410
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you please re-base this PR on top of a current version of `haskell-updates` to resolve the merge conflicts?

@peti Yes, since the conflicts are only internal to `haskell-updates`. But it seems that you added a commit that obsoletes my PR. Also, it seems that it doesn't work anymore because `haskell-lsp` has advanced to 0.19.0.0 in the meantime.
