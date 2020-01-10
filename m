From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix store imports from NixOS modules
Date: Fri, 10 Jan 2020 14:55:43 +0000
Message-ID: <77416.c573067252@nixpkgs.nixlore.dev>
In-Reply-To: <77416@nixpkgs.nixlore.dev>
References: <77416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77416#issuecomment-573067252
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, hydra calls `nix-build lib/tests/release.nix` which runs all tests in a nix-build, I'll work on a fix
