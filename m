From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running tests with buildRustCrate
Date: Tue, 28 Jan 2020 22:32:00 +0000
Message-ID: <59177.c579494954@nixpkgs.nixlore.dev>
In-Reply-To: <59177@nixpkgs.nixlore.dev>
References: <59177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59177#issuecomment-579494954
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kolloch yes it kind of is done. `buildRustCrate` is able to build test tests. I skipped execution of them for now. That can be done with simple `pkgs.runCommand` invocations as I contributed to `crate2nix`.

Is there a need to have proper execution in nixpkgs? I think it would be a honorable long-term goal.
