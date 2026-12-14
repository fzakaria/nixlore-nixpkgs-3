From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mago: 1.59.0 -> 1.66.2
Date: Mon, 14 Dec 2026 19:10:13 +0000
Message-ID: <588720.c7710751543@nixpkgs.nixlore.dev>
In-Reply-To: <588720@nixpkgs.nixlore.dev>
References: <588720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588720#issuecomment-7710751543
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rust 100 is on master just not the default (yet, staging-next merge PR is already open so it's probably going to take about a week?).

https://github.com/NixOS/nixpkgs/blob/ca8e4358f204a2ef189284352d7a8cc7d6692183/pkgs/top-level/all-packages.nix#L3637

Just use `rustPackages_1_100.rustPlatform`.
