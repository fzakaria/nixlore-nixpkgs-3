From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell/generic-builder.nix: Fix C lib multiple inclusions
Date: Sun, 17 May 2020 20:37:47 +0000
Message-ID: <87881.c629857181@nixpkgs.nixlore.dev>
In-Reply-To: <87881@nixpkgs.nixlore.dev>
References: <87881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87881#issuecomment-629857181
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah the libraries would override each other, which is why in https://github.com/NixOS/nixpkgs/pull/84985#pullrequestreview-405946347 I mentioned how it should be properly fixable
