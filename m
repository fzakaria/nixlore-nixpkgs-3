From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add shamilton to maintainers
Date: Sat, 16 May 2020 12:01:33 +0000
Message-ID: <87935.r413070836@nixpkgs.nixlore.dev>
In-Reply-To: <87935@nixpkgs.nixlore.dev>
References: <87935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87935#pullrequestreview-413070836
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

your package should be inserted in the wider nixpkgs with a `callPackage` expression in `pkgs/top-level/all-packages.nix`

Also please confirm that the point of this PR is to init otpgen.

EDIT: #87887
