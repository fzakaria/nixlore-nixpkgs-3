From: "pschuprikov" <pschuprikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] haskellPackages.glpk-hs: fix for ghc-8.6
Date: Tue, 17 Dec 2019 15:11:27 +0000
Message-ID: <64895.c566583341@nixpkgs.nixlore.dev>
In-Reply-To: <64895@nixpkgs.nixlore.dev>
References: <64895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64895#issuecomment-566583341
X-GitHub-Login: pschuprikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are still deprecation errors. A pending upstream PR https://github.com/jyp/glpk-hs/pull/11 from which I've taken the patch hasn't been merged yet. I'll remove `overrideSrc` part then.
