From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added composable version of `filterSource` to `lib`
Date: Tue, 02 Jan 2018 18:15:57 +0000
Message-ID: <33312.c354836970@nixpkgs.nixlore.dev>
In-Reply-To: <33312@nixpkgs.nixlore.dev>
References: <33312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33312#issuecomment-354836970
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Do you think it's ok to break existing uses of `haskellPackages.callCabal2nix "foo" (builtins.filterSource ...) {}` and instruct users to switch to `cleanSourceWith`? If not, we may want to hold off on merging this, as it doesn't really solve what I was originally hoping to solve.
