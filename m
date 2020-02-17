From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell generic-builder: fix Darwin regression for lmdb
Date: Mon, 17 Feb 2020 07:50:38 +0000
Message-ID: <80191.r359538523@nixpkgs.nixlore.dev>
In-Reply-To: <80191@nixpkgs.nixlore.dev>
References: <80191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80191#pullrequestreview-359538523
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Eh this should be fine. I don't think we'll encounter any other extensions being marketed as dylib's, and if so it's not really our fault anyways.

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
