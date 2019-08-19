From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hakyll: jailbreak
Date: Mon, 19 Aug 2019 11:16:11 +0000
Message-ID: <66833.c522525387@nixpkgs.nixlore.dev>
In-Reply-To: <66833@nixpkgs.nixlore.dev>
References: <66833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66833#issuecomment-522525387
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`doJailbreak` is a pretty blunt instrument. The comments in `haskell-modules/lib.nix` suggest it's better to use a patch instead. Is that still the current thinking?

FYI upstream has the fix now: https://github.com/jaspervdj/hakyll/pull/721
