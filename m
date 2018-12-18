From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-qt: 0.2.10 -> 0.2.11
Date: Tue, 18 Dec 2018 22:54:52 +0000
Message-ID: <52175.c448402554@nixpkgs.nixlore.dev>
In-Reply-To: <52175@nixpkgs.nixlore.dev>
References: <52175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52175#issuecomment-448402554
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64 is broken on master as neovim doesn't build on aarch64 currently, so the error is nto related to this package.

see also https://hydra.nixos.org/job/nixos/unstable-aarch64/nixpkgs.neovim-qt.aarch64-linux
