From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim-addon-nix seems to no longer work with neovim
Date: Sat, 26 Jan 2019 16:51:23 +0000
Message-ID: <54585.c457846254@nixpkgs.nixlore.dev>
In-Reply-To: <54585@nixpkgs.nixlore.dev>
References: <54585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54585#issuecomment-457846254
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently the nix/vam instrumentation installs things at each startup
https://github.com/NixOS/nixpkgs/blob/5aeaedc6e4385be43bb93e0cb4f0bad3666bddf4/pkgs/misc/vim-plugins/vim-utils.nix#L285-L295

Honestly, I have a hard time understanding what happens here.
