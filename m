From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.5.7 -> 0.5.8
Date: Thu, 02 May 2019 16:25:54 +0000
Message-ID: <60539.c488739499@nixpkgs.nixlore.dev>
In-Reply-To: <60539@nixpkgs.nixlore.dev>
References: <60539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60539#issuecomment-488739499
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, ok. So I made shared library build optional and tested it using `nix-build -E "(import ./default.nix {}).solc.override { buildSharedLibrary = true; }"`. It works fine for me.

Now I also enabled tests on darwin, but I have no MacOS machine to try if the tests works correctly on it. @Lassulus could you ask @GrahamcOfBorg to build it again? Thank you so much.
