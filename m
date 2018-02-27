From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diceware: init at 0.9.3
Date: Tue, 27 Feb 2018 10:53:20 +0000
Message-ID: <35569.c368830477@nixpkgs.nixlore.dev>
In-Reply-To: <35569@nixpkgs.nixlore.dev>
References: <35569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35569#issuecomment-368830477
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The author has started [marking](https://github.com/ulif/diceware/issues/46#issuecomment-368826743) the broken tests, so that they [don't run by default](https://github.com/ulif/diceware/commit/a7d844df76cd4b95a717f21ef5aa6167477b6733#diff-b91f3d5bd63fcd17221b267e851608e8R2).

Will this setting be followed by `buildPythonApplication`, or do we need to explicitly tell it to?
