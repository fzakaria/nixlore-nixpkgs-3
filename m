From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-lsp: init at 2019-12-17
Date: Wed, 04 Mar 2020 03:22:12 +0000
Message-ID: <76109.c594304817@nixpkgs.nixlore.dev>
In-Reply-To: <76109@nixpkgs.nixlore.dev>
References: <76109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76109#issuecomment-594304817
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This plugin will trigger a failure when used since its vimscript plugin will try to become a build system of its own, and 'install' things.
```
Error detected while processing /nix/store/v587bnyaydim9fal8l4p7s2v276lxbxn-vimplugin-nvim-lsp-3bcc387/share/vim-plugins/nvim-lsp/plugin/nvim_lsp.vim:
  line    9:
  E5108: Error executing lua Vim:E739: Cannot create directory /homeless-shelter: permission denied
```
