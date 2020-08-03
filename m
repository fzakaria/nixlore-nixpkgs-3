From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapNeovim: consolidate makeWrapper arguments and more
Date: Mon, 03 Aug 2020 20:59:48 +0000
Message-ID: <88110.c668238980@nixpkgs.nixlore.dev>
In-Reply-To: <88110@nixpkgs.nixlore.dev>
References: <88110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88110#issuecomment-668238980
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar 

The line `rm $out/share/applications/nvim.desktop $out/bin/nvim` causes my `home-manager switch` to fail on MacOS with

> rm: cannot remove '/nix/store/k3qk58j2yin6hild853fjhrcqcpgws5a-neovim-master/share/applications/nvim.desktop': No such file or directory

Does not happen on an older commit of `nixpkgs` (have it pinned with `niv`)
