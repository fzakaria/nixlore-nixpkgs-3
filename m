From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-gc-start[19181]: error: $XDG_CONFIG_HOME and $HOME are not set
Date: Mon, 15 May 2017 16:22:10 +0000
Message-ID: <25805.c301526758@nixpkgs.nixlore.dev>
In-Reply-To: <25805@nixpkgs.nixlore.dev>
References: <25805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25805#issuecomment-301526758
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by https://github.com/NixOS/nix/commit/465cb6824401541d82489e11b5223dbfd50bb132.
