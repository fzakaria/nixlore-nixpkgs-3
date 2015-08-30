From: "dfoxfranke" <dfoxfranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: stop pre-pending "haskell-" to package names
Date: Sun, 30 Aug 2015 18:17:44 +0000
Message-ID: <9538.c136165888@nixpkgs.nixlore.dev>
In-Reply-To: <9538@nixpkgs.nixlore.dev>
References: <9538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9538#issuecomment-136165888
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What happens if I do both `nix-env -i curl` and `nix-env -iA haskellPackages.curl`?
