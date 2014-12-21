From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-option: Print the outPath of derivation for option values.
Date: Sun, 21 Dec 2014 00:31:25 +0000
Message-ID: <5405.c67755490@nixpkgs.nixlore.dev>
In-Reply-To: <5405@nixpkgs.nixlore.dev>
References: <5405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5405#issuecomment-67755490
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens right, I will do that as part of the pull request #5415 as I am refactoring this code to handle sub-modules properly.

`lib.showVal` is not interesting as it wraps everything under a verbose textbase output, where the goal here is to stay as much as possible close to the Nix expressions.
