From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sshKey in nix.buildMachines can inadvertently be imported into the nix store
Date: Mon, 30 Sep 2019 14:29:22 +0000
Message-ID: <69900.c536588032@nixpkgs.nixlore.dev>
In-Reply-To: <69900@nixpkgs.nixlore.dev>
References: <69900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69900#issuecomment-536588032
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relevant is https://github.com/NixOS/nixpkgs/pull/47636 which adds a submodule for the things you can configure
