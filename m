From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/fish: generate autocompletions from man pages"
Date: Tue, 26 Feb 2019 23:50:40 +0000
Message-ID: <56439.c467663629@nixpkgs.nixlore.dev>
In-Reply-To: <56439@nixpkgs.nixlore.dev>
References: <56439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56439#issuecomment-467663629
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw, it would be nice to have `nixos/tests/fish.nix` which
* tests the new feature of generating completions from man pages and
* fails in the previous situation due to collisions.
