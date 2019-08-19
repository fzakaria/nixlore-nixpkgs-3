From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.boltztrap2: moving cmake to nativeBuildInputs
Date: Mon, 19 Aug 2019 16:56:08 +0000
Message-ID: <66939.c522663491@nixpkgs.nixlore.dev>
In-Reply-To: <66939@nixpkgs.nixlore.dev>
References: <66939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66939#issuecomment-522663491
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why were the tests removed?

They were not enabled in the first place. 

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/boltztrap2/default.nix#L31
