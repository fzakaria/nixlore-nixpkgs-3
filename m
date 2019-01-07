From: "kristoff3r" <kristoff3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: value is null while a set was expected, at pkgs/top-level/default.nix:63:5 (when nixops deploy)
Date: Mon, 07 Jan 2019 10:08:04 +0000
Message-ID: <51858.c451884709@nixpkgs.nixlore.dev>
In-Reply-To: <51858@nixpkgs.nixlore.dev>
References: <51858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51858#issuecomment-451884709
X-GitHub-Login: kristoff3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It comes from this commit, which fixed another (related) error: https://github.com/NixOS/nixpkgs/commit/56e12aae54bc67cabe5aa7c8d055438af4f62b5e

Based on the discussion in https://discourse.nixos.org/t/nixops-stopped-working/1527, it seems like a fix is already in nixops, and it worked for me when I updated to a newer nixops version.
