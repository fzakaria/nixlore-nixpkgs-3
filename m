From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovim: add standalone module to configure it
Date: Sun, 17 Feb 2019 11:12:33 +0000
Message-ID: <55635.c464443324@nixpkgs.nixlore.dev>
In-Reply-To: <55635@nixpkgs.nixlore.dev>
References: <55635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55635#issuecomment-464443324
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

another motivation is to be able to merge neovim configurations. I have a global neovim with minimal python haskell/environments and when I enter a project, I have a nix-shell that generates a neovim configuration adapted for that project (with the proper python3 environment).
