From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Neovim: 0.3.8 -> 0.4.2
Date: Fri, 27 Sep 2019 18:17:16 +0000
Message-ID: <68882.c536046068@nixpkgs.nixlore.dev>
In-Reply-To: <68882@nixpkgs.nixlore.dev>
References: <68882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68882#issuecomment-536046068
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just wanted to mention that this PR has now made it into the `nixpkgs-unstable` channel, and so I'm now getting the same error as @paulreimer when I try to update my Nix configuration on my macOS. So it seems that now anyone using `nixpkgs-unstable` on macOS (and updates the channel) can on longer install Neovim (unless they install from another channel like `nixpkgs-19.09-darwin` or `nixpkgs-19.03-darwin`).
