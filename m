From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: add the linkWithGold function to link packages with ld.gold
Date: Tue, 06 Jun 2017 14:46:49 +0000
Message-ID: <24692.c306509337@nixpkgs.nixlore.dev>
In-Reply-To: <24692@nixpkgs.nixlore.dev>
References: <24692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24692#issuecomment-306509337
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if `linkWithGold` should also pass `--ghc-option=-optl-lm` to the package it's compiling. Maybe also `--ghc-option=-optl-pthread`.
