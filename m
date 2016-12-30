From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `intero` is broken: `stack` cannot run `intero`
Date: Fri, 30 Dec 2016 23:22:28 +0000
Message-ID: <21495.c269834229@nixpkgs.nixlore.dev>
In-Reply-To: <21495@nixpkgs.nixlore.dev>
References: <21495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21495#issuecomment-269834229
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stack has never supported this, if it worked it was a miracle. Stack's Nix Integration is only meant to install non-haskell dependencies via Nix, the Haskell deps are still compiled by stack
