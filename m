From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: export `haskellBuildInputs`
Date: Mon, 12 Dec 2016 16:26:51 +0000
Message-ID: <21097.c266476765@nixpkgs.nixlore.dev>
In-Reply-To: <21097@nixpkgs.nixlore.dev>
References: <21097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21097#issuecomment-266476765
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For example:

    (haskellPackages.async.override { mkDerivation = x: x; }).libraryHaskellDepends
