From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.megaparsec: disable tests on version 6.5
Date: Tue, 18 Dec 2018 11:29:33 +0000
Message-ID: <52451.r186023012@nixpkgs.nixlore.dev>
In-Reply-To: <52451@nixpkgs.nixlore.dev>
References: <52451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52451#pullrequestreview-186023012
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please disable the tests in `release-18.09`, but not in `master`- The `master` build has succeeded fine, and I am worried that the disabled test suite will not be re-enabled when the inevitable update to 7.x arrives soon.
