From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impossible to write a derivation for a stack application
Date: Sun, 24 Mar 2019 18:37:36 +0000
Message-ID: <57942.c475987052@nixpkgs.nixlore.dev>
In-Reply-To: <57942@nixpkgs.nixlore.dev>
References: <57942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57942#issuecomment-475987052
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading the docs a bit more closely it technically only mentions that it should be used to create `nix-shell`s but perhaps  we should  revert https://github.com/NixOS/nixpkgs/pull/30072 such that the derivation can't be used with `nix-build` if we don't plan on maintaining that usecase
