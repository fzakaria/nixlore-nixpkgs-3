From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of composableDerivation
Date: Tue, 12 Jun 2018 12:43:19 +0000
Message-ID: <18763.c396575646@nixpkgs.nixlore.dev>
In-Reply-To: <18763@nixpkgs.nixlore.dev>
References: <18763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18763#issuecomment-396575646
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This currently bites me, because the ruby build fails on my Linux machine with a segmentation fault. I'd like to use `vim_configurable`, but can't figure out how to disable ruby support in `composableDerivation`.

**Edit:** Figured it out. It seems it's just `config.vim.ruby = false;` in `~/.config/nixpkgs/config.nix`.
I'd still love for composableDerivation to disappear.
