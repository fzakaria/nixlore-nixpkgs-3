From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal2nix: assumes index is in ~/.cabal
Date: Fri, 18 Aug 2017 14:31:14 +0000
Message-ID: <25777.c323369543@nixpkgs.nixlore.dev>
In-Reply-To: <25777@nixpkgs.nixlore.dev>
References: <25777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25777#issuecomment-323369543
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please call `cabal2nix` with the option `--hackage-db=PATH`.
