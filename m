From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] CRAN R packages, rewritten
Date: Mon, 01 Dec 2014 13:15:36 +0000
Message-ID: <5078.c65062789@nixpkgs.nixlore.dev>
In-Reply-To: <5078@nixpkgs.nixlore.dev>
References: <5078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5078#issuecomment-65062789
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two packages, auto-generated one and hand-written one, is acceptable.
Combined `cran-packages.nix` and `default-overrides.nix` into `default.nix` and renamed `sources.nix` to `cran-packages.nix`.
