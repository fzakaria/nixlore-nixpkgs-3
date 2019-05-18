From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-unwrapped: don't fix cmake
Date: Sat, 18 May 2019 05:39:39 +0000
Message-ID: <61485.c493650399@nixpkgs.nixlore.dev>
In-Reply-To: <61485@nixpkgs.nixlore.dev>
References: <61485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61485#issuecomment-493650399
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when in a nix-shell -A neovim-unwrapped, the patchPhase will patch files for no reason, hence when trying to develop on neovim, it gets harder to commit actual changes.
