From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim: neomake plugin not building
Date: Mon, 22 Feb 2016 19:10:05 +0000
Message-ID: <13044.c187323965@nixpkgs.nixlore.dev>
In-Reply-To: <13044@nixpkgs.nixlore.dev>
References: <13044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13044#issuecomment-187323965
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`neomakeCustom` resolve the same issue for me when using just buildVimPlugin. @seagreen: perhaps an update to https://github.com/NixOS/nixpkgs/blob/master/pkgs/misc/vim-plugins/default.nix is in order?
