From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.wordfreq and dependencies
Date: Wed, 04 Apr 2018 22:11:17 +0000
Message-ID: <37784.c378761382@nixpkgs.nixlore.dev>
In-Reply-To: <37784@nixpkgs.nixlore.dev>
References: <37784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37784#issuecomment-378761382
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated all expressions so that the tests pass and so that all packages are tested. Please have a look.

The Korean and Japanese dictionaries are indeed optional dependencies of wordfreq (cf. https://github.com/LuminosoInsight/wordfreq#additional-cjk-installation), so I disabled the respective tests.
