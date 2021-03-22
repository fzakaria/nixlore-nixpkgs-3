From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.vim-go: set g:go_bin_path to work with pure nix-shell
Date: Mon, 22 Mar 2021 00:51:27 +0000
Message-ID: <86626.c803695803@nixpkgs.nixlore.dev>
In-Reply-To: <86626@nixpkgs.nixlore.dev>
References: <86626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86626#issuecomment-803695803
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also might be possible to use `propagatedUserEnvPkgs` to export go. But that's more of a hack, and may have surprising results if it replaces an already present go package.
