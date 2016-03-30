From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jenkins: copy .war to $out, fixes #14137
Date: Wed, 30 Mar 2016 17:00:26 +0000
Message-ID: <14319.c203527084@nixpkgs.nixlore.dev>
In-Reply-To: <14319@nixpkgs.nixlore.dev>
References: <14319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14319#issuecomment-203527084
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran `nix-build ./nixos/release-combined.nix -A nixos.tests.jenkins` and it still passes.
