From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple layers docker images don't work
Date: Mon, 31 Jul 2017 10:38:08 +0000
Message-ID: <27632.c319031806@nixpkgs.nixlore.dev>
In-Reply-To: <27632@nixpkgs.nixlore.dev>
References: <27632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27632#issuecomment-319031806
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Fuuzetsu Thanks for your example. I also reproduce with `nix-build ./ -A dockerTools.examples.redis` and I submitted a PR to fix this.
