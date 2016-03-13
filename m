From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-hs-blake2: fix dependency on libb2
Date: Sun, 13 Mar 2016 20:30:39 +0000
Message-ID: <13863.c196046928@nixpkgs.nixlore.dev>
In-Reply-To: <13863@nixpkgs.nixlore.dev>
References: <13863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13863#issuecomment-196046928
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti PR https://github.com/NixOS/nixpkgs/pull/13716 removes `b2` from the package list. It's still mentioned in `haskell-packages.nix`. Is there any haskell package set that's not caught by the override or are we save merging it?
