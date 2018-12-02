From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages.nix: Alias self to res, deprecating self
Date: Sun, 02 Dec 2018 19:45:46 +0000
Message-ID: <51401.c443536025@nixpkgs.nixlore.dev>
In-Reply-To: <51401@nixpkgs.nixlore.dev>
References: <51401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51401#issuecomment-443536025
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh maybe not then! ```with pkgs;``` here does a similar thing. It's used inconsistently though.
