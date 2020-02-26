From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mercurial: add withPackages
Date: Wed, 26 Feb 2020 23:07:08 +0000
Message-ID: <81100.c591690661@nixpkgs.nixlore.dev>
In-Reply-To: <81100@nixpkgs.nixlore.dev>
References: <81100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81100#issuecomment-591690661
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is it really required to put evolve into buildInputs? Can't we just use `hg --config extensions.evolve= evolve` inside virtual env or nix-shell?
