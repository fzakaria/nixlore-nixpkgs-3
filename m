From: "fmpwizard" <fmpwizard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: 1.12.7 -> 1.12.8, 1.11.12 -> 1.11.13
Date: Fri, 30 Aug 2019 12:01:28 +0000
Message-ID: <66595.c526574990@nixpkgs.nixlore.dev>
In-Reply-To: <66595@nixpkgs.nixlore.dev>
References: <66595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66595#issuecomment-526574990
X-GitHub-Login: fmpwizard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case anyone ends here with the issue of not matching sha256 when trying to submit a PR, instead of:

`nix-prefetch-url --unpack https://dl.google.com/go/go1.12.7.src.tar.gz`

you need

`nix-prefetch-url https://dl.google.com/go/go1.12.7.src.tar.gz`

Don't pass the `--unpack` parameter
