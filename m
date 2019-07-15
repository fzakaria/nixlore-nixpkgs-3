From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ensure coc extension plugins work out of the box
Date: Mon, 15 Jul 2019 20:18:17 +0000
Message-ID: <64560.c511553706@nixpkgs.nixlore.dev>
In-Reply-To: <64560@nixpkgs.nixlore.dev>
References: <64560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64560#issuecomment-511553706
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try `configure.plug.plugins` instead of `configure.packages.myVimPackages.start`
E.g. https://github.com/rvolosatovs/infrastructure/blob/3bfd3fa5ba0a2e281dc847d52a2563d3e7620eab/nixpkgs/neovim/default.nix#L7-L40
