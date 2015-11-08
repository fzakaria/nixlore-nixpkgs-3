From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs: 0.3.8 -> 0.3.9
Date: Sun, 08 Nov 2015 21:18:36 +0000
Message-ID: <10786.c154874802@nixpkgs.nixlore.dev>
In-Reply-To: <10786@nixpkgs.nixlore.dev>
References: <10786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10786#issuecomment-154874802
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please move such packages out of `go-packages.nix` and out of the `goPackages` attribute set. Exposing the fact that they're written in Go is an implementation detail irrelevant to users.
