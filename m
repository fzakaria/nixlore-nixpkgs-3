From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell: to-do list of potentially out-dated overrides
Date: Sun, 21 Feb 2021 18:59:22 +0000
Message-ID: <86500.c782907406@nixpkgs.nixlore.dev>
In-Reply-To: <86500@nixpkgs.nixlore.dev>
References: <86500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86500#issuecomment-782907406
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW. Stackage currently removed the upper bound on the `hnix-store-core` that is still unmaintained there. We by the team voted for removal, so it would happen eventually, https://github.com/commercialhaskell/stackage/issues/5872. I do not know their schedules & all procedure of how Nixpkgs inherits with LTS & Nightly presence. But boundary removal means that `hnix-store-core` hardcode version derivation overrides soon would be out-dated or changed, which this thread is about.
