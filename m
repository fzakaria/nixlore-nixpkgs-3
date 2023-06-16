From: "sielicki" <sielicki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zsh: Fix tramp support
Date: Fri, 16 Jun 2023 04:50:28 +0000
Message-ID: <67225.c1594093575@nixpkgs.nixlore.dev>
In-Reply-To: <67225@nixpkgs.nixlore.dev>
References: <67225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67225#issuecomment-1594093575
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this should be undone or made opt-in, tramp documents how to work around this [here](https://www.gnu.org/software/emacs/manual/html_node/tramp/Remote-shell-setup.html) and adding emacs-specific hacks to all systems that install zsh is gross.

related: https://github.com/LnL7/nix-darwin/pull/635
