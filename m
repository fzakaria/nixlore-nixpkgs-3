From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Mon, 11 May 2020 11:45:14 +0000
Message-ID: <76653.c626652214@nixpkgs.nixlore.dev>
In-Reply-To: <76653@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#issuecomment-626652214
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Did `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 76653"`
* Ran `agda` (no errors)
* Did `nix-build` on `nixos/tests/agda.nix` (Compiled the whole standard library. No errors.)
