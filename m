From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GitHub Actions: check editorconfig in PRs
Date: Wed, 20 May 2020 11:57:59 +0000
Message-ID: <87853.c631428546@nixpkgs.nixlore.dev>
In-Reply-To: <87853@nixpkgs.nixlore.dev>
References: <87853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87853#issuecomment-631428546
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`haskell-modules/hackage-packages.nix` has 230755 indentation errors + 66 whitespace errors.

The rest of the repo only has 19455 errors total including indentation errors.

So I guess it either needs to be excluded from this check or fixed in `hackage2nix` somehow.

Opened a draft PR for fixes. https://github.com/NixOS/nixpkgs/pull/88431

Opened another draft PR for the manuals. https://github.com/NixOS/nixpkgs/pull/88488
