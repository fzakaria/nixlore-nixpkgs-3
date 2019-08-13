From: "rummik" <rummik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zsh: do not set ZSH prompt to the 'walters' style
Date: Tue, 13 Aug 2019 23:31:18 +0000
Message-ID: <38535.c521046953@nixpkgs.nixlore.dev>
In-Reply-To: <38535@nixpkgs.nixlore.dev>
References: <38535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38535#issuecomment-521046953
X-GitHub-Login: rummik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been switching to home-manager for personal dotfiles management, and this took quite a bit of digging to find where my theme was being mangled.  It's very non-obvious that NixOS is setting the prompt to something other than the ZSH default.
