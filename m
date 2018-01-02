From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added composable version of `filterSource` to `lib`
Date: Tue, 02 Jan 2018 06:18:19 +0000
Message-ID: <33312.c354708319@nixpkgs.nixlore.dev>
In-Reply-To: <33312@nixpkgs.nixlore.dev>
References: <33312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33312#issuecomment-354708319
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose it's not actually possible to apply `builtins.filterSource` to a derivation output no matter what, so I've settled for a convenience function that checks if a source can be filtered (and added an assertion to make sure we're being given an argument we can use)
