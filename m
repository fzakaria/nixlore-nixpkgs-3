From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add pkgs.nixosTest
Date: Sat, 27 Oct 2018 03:24:51 +0000
Message-ID: <47684.r169041480@nixpkgs.nixlore.dev>
In-Reply-To: <47684@nixpkgs.nixlore.dev>
References: <47684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47684#pullrequestreview-169041480
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I really appreciate making a few things a bit more overridable, applying `nixpkgs.pkgs` to all machines really is a blocker here, because it makes tests behave differently than by using `<nixpkgs/nixos/tests/make-test.nix>` or even `<nixpkgs/nixoslib/testing.nix>`.
