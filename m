From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use nix 2.0 commands in nixos-rebuild
Date: Fri, 24 Aug 2018 22:53:02 +0000
Message-ID: <45595.c415902664@nixpkgs.nixlore.dev>
In-Reply-To: <45595@nixpkgs.nixlore.dev>
References: <45595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45595#issuecomment-415902664
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I find the nix 2.0 build almost unusable if you're actually developing (as opposed to just installing packages from Hydra).    While it's true that you can run `nix log` to get the failed output after-the-fact, if you're in an interactive edit-compile-test cycle it's much more natural to get your compiler/test output interactively as it proceeds instead of waiting for it to fail and then having to run a second command once it does.
