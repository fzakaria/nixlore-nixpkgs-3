From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Fix vim-plugin dependencies
Date: Mon, 24 Dec 2018 21:24:45 +0000
Message-ID: <52767.c449772152@nixpkgs.nixlore.dev>
In-Reply-To: <52767@nixpkgs.nixlore.dev>
References: <52767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52767#issuecomment-449772152
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally fixed the eval issues.
@GrahamcOfBorg build vimUtils.test_vim_with_vim_nix vimUtils.test_vim_with_vim_nix_using_pathogen vimUtils.test_vim_with_vim_nix_using_plug vimPackages.vim-nix vimPackages.ncm2-jedi``
