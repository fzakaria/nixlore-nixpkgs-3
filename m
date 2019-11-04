From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos: add python testing support
Date: Mon, 04 Nov 2019 18:23:17 +0000
Message-ID: <71684.c549483588@nixpkgs.nixlore.dev>
In-Reply-To: <71684@nixpkgs.nixlore.dev>
References: <71684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71684#issuecomment-549483588
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, `nixos/doc/manual/development/writing-nixos-tests.xml` should be `make-test-python.nix` - we don't replace `make-test.nix` yet, and following the docs after this PR is merged would just fail.
