From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.matplotlib: unmark as broken
Date: Wed, 04 Sep 2019 19:03:47 +0000
Message-ID: <68102.c528040449@nixpkgs.nixlore.dev>
In-Reply-To: <68102@nixpkgs.nixlore.dev>
References: <68102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68102#issuecomment-528040449
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please target the branch `haskell-updates` with updates that modify `configuration-hackage2nix.yaml`. There are automatic re-generation procedures in place that update `hackage-packages.nix` based on that file, and those processes work on `haskell-updates` -- not `master`.
