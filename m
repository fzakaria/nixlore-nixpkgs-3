From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv substitute: avoid using a temporary file
Date: Tue, 13 Jan 2015 03:12:15 +0000
Message-ID: <5714.c69689276@nixpkgs.nixlore.dev>
In-Reply-To: <5714@nixpkgs.nixlore.dev>
References: <5714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5714#issuecomment-69689276
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The specific one that fails for me is `/nix/store/jfz1mx3z010yzciiwywhzsmi7r46zj8r-stdenv-darwin/setup: line 393: /nix/store/cyz9czab861bil6akhr3iy06iw252b7j-hook/nix-support/setup-hook: Permission denied`, which seems to come from `makeSetupHook` in `trivial-builders.nix`.
