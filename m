From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `intero` is broken: `stack` cannot run `intero`
Date: Sun, 01 Jan 2017 17:20:04 +0000
Message-ID: <21495.c269911216@nixpkgs.nixlore.dev>
In-Reply-To: <21495@nixpkgs.nixlore.dev>
References: <21495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21495#issuecomment-269911216
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, but you can avoid that and make everything work by setting `resolver:` to match the ghc version installed via nix - e.g. https://github.com/anderspapitto/nix-stack-ghcjs-demo/blob/master/stack.yaml#L1
