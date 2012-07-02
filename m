From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Curl bug makes nix all mental. One-line fix.
Date: Mon, 02 Jul 2012 04:10:42 +0000
Message-ID: <28.c6700183@nixpkgs.nixlore.dev>
In-Reply-To: <28@nixpkgs.nixlore.dev>
References: <28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28#issuecomment-6700183
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually updating curl is not a problem because fetchurl is a "fixed-output" derivation that doesn't cause a rebuild if the dependencies of fetchurl change.
