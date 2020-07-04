From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovim: add standalone module to configure it
Date: Sat, 04 Jul 2020 16:09:26 +0000
Message-ID: <55635.c653783957@nixpkgs.nixlore.dev>
In-Reply-To: <55635@nixpkgs.nixlore.dev>
References: <55635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55635#issuecomment-653783957
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the pointer, I am not saying you can't work around nixos, but nix is in good at handling dependencies and in this case it doesn't, for instance in my unicode example, either I wish installing unicode-vim would add `let g:Unicode_data_directory` to my customRC without my intervention (better than patching unicode-vim).
