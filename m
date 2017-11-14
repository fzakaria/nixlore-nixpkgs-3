From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Semi-automated Emacs package updates
Date: Tue, 14 Nov 2017 19:43:45 +0000
Message-ID: <31334.c344374761@nixpkgs.nixlore.dev>
In-Reply-To: <31334@nixpkgs.nixlore.dev>
References: <31334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31334#issuecomment-344374761
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer You are right, I forgot about it. But we are missing the ability to build all emacs packages, right? `nix-build -A emacs25PackagesNg` fails with `Package … is marked as broken, refusing to evaluate`, and hydra and nox-review do not recurse into emacs25PackagesNg.
