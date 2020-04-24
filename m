From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.vimPlugins.youcompleteme fails to start server
Date: Fri, 24 Apr 2020 02:30:02 +0000
Message-ID: <83977.c618767420@nixpkgs.nixlore.dev>
In-Reply-To: <83977@nixpkgs.nixlore.dev>
References: <83977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83977#issuecomment-618767420
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand you correctly you're using vim-plug directly to manage your plugins and wanting to use the global vimPlugins.youcompleteme package to avoid building YCM with vim-plug. I believe other distros support this use case but I don't think we do. (It would probably be exposed separately as a top-level package rather than within vimPlugins.) As far as I know nixpkg's vimPlugins are only supported using [nixpkg's vimPlugins infrastructure](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/vim.section.md).
