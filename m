From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic: improve usability
Date: Thu, 25 Jul 2019 20:49:33 +0000
Message-ID: <65213.r266877200@nixpkgs.nixlore.dev>
In-Reply-To: <65213@nixpkgs.nixlore.dev>
References: <65213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65213#pullrequestreview-266877200
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good! The main ones that I care about working are pkgsStatic.proot and pkgsStatic.nix (still requires https://github.com/NixOS/nixpkgs/pull/56281 unfortunately). Eventually we need to add a release-static.nix to make sure these are not breaking between changes (or piggyback off release-cross.nix).

Reviewed-by: matthewbauer <matthewbauer@users.noreply.github.com>
