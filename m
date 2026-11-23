From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage Nightly 2026-09-13 -> Nightly 2026-12-18
Date: Mon, 23 Nov 2026 11:33:07 +0000
Message-ID: <591265.c7099788947@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265#issuecomment-7099788947
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261123113307.G-aQWBJRakQoBVbBRsveN-T2sw99XRzgxOXH6aFKU3w@z>

network failure seems like a flaky test, https://github.com/haskell/network/issues/666. Stackage doesn't even attempt to run the test suite.
