From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/testing: add deprecation notice for Perl VM tests
Date: Mon, 10 Feb 2020 00:24:35 +0000
Message-ID: <79335.c583913125@nixpkgs.nixlore.dev>
In-Reply-To: <79335@nixpkgs.nixlore.dev>
References: <79335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79335#issuecomment-583913125
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, `nixosTest` seems to be quite newer the `import ./make-test.nix` pattern, which can still be used to execute perl tests.

I don't think it makes any sense to introduce a `nixosTestPerl` at least :laughing:
