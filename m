From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate packageOverrides?
Date: Fri, 21 Dec 2018 19:33:47 +0000
Message-ID: <43266.c449479033@nixpkgs.nixlore.dev>
In-Reply-To: <43266@nixpkgs.nixlore.dev>
References: <43266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43266#issuecomment-449479033
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@asymmetric As documented in the warning in my PR https://github.com/NixOS/nixpkgs/pull/43560/files#diff-69df24a05ec3d577cb638113e9837ae1R119 :
take only the value of packageOverrides, and replace `pkgs: with pkgs;` with `self: super: with self;`, then put it in a .nix file in `~/.config/nixpkgs/overlays`.
