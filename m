From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vim: idiomatic nix filetype plugin
Date: Tue, 24 Apr 2018 21:00:36 +0000
Message-ID: <39260.c384078342@nixpkgs.nixlore.dev>
In-Reply-To: <39260@nixpkgs.nixlore.dev>
References: <39260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39260#issuecomment-384078342
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have broken the basic filetype support. I have no idea why but `ftplugin/nix.vim` only contains this (both on linux and darwin):

```vim
" Only do this when not done yet for this buffer
if exists("b:did_ftplugin")
```
