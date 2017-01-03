From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Small improvements to development GHC derivations
Date: Tue, 03 Jan 2017 12:55:02 +0000
Message-ID: <21393.c270108433@nixpkgs.nixlore.dev>
In-Reply-To: <21393@nixpkgs.nixlore.dev>
References: <21393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21393#issuecomment-270108433
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's do this as follows: We'll merge these patches *now* and wait for Hydra to compile them. Then we enable the test suite by default to determine (a) whether the build still works and (b) how much longer it takes to build ghc-HEAD when the test suite is run. I'd like to enable it by default, but I'd rather not do it if it means that the build will then take several hours. (I seem to recall that the test suite was super extensive and slow, but I may be wrong.)
