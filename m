From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.texmath: fix ghc710x build inputs
Date: Wed, 07 Sep 2016 17:13:30 +0000
Message-ID: <18397.c245351849@nixpkgs.nixlore.dev>
In-Reply-To: <18397@nixpkgs.nixlore.dev>
References: <18397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18397#issuecomment-245351849
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Line 216 is the only change, I sorted the lines and moved a few other `<ghc8.x` comment. I can make this a single line diff if you want.
