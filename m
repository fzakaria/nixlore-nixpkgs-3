From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of composableDerivation
Date: Sat, 21 Jul 2018 16:35:55 +0000
Message-ID: <18763.c406808382@nixpkgs.nixlore.dev>
In-Reply-To: <18763@nixpkgs.nixlore.dev>
References: <18763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18763#issuecomment-406808382
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be a good idea to move lib.composableDerivation to aliases.nix. Once d68322504a53d72eae29dca959936f544f54672a is reverted, this would prevent PRs to Nixpkgs from reintroducing composableDerivation. This would be a little bit more convenient to people who rely on it outside of Nixpkgs.
