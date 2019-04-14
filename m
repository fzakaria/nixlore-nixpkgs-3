From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tedicross: init at 0.8.7
Date: Sun, 14 Apr 2019 17:34:25 +0000
Message-ID: <58096.c483024600@nixpkgs.nixlore.dev>
In-Reply-To: <58096@nixpkgs.nixlore.dev>
References: <58096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58096#issuecomment-483024600
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should add your package to `pkgs/development/node-packages/node-packages-v10.json` instead and then call the `generate.sh` script.

This is also described in the manual: https://nixos.org/nixpkgs/manual/#node.js-packages
