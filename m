From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: init at 1.0.0
Date: Thu, 09 Apr 2020 07:48:25 +0000
Message-ID: <75507.c611384653@nixpkgs.nixlore.dev>
In-Reply-To: <75507@nixpkgs.nixlore.dev>
References: <75507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75507#issuecomment-611384653
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I've managed to get a pure (I think) k3s derivation written (and [merged](https://github.com/NixOS/nixpkgs/blob/718305392f0e66ac4693eaaf66e49fce8a3ae744/pkgs/applications/networking/cluster/k3s/default.nix) too!).

I'm hopeful that I've got it building correctly so it can replace patchelfing the upstream binary. If you want to either improve the derivation or use it and make sure I didn't mess anything up, both of those things would be appreciated!
