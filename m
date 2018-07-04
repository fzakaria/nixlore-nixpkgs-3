From: "gavinrogers" <gavinrogers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flask doesn't work with nix-shell
Date: Wed, 04 Jul 2018 09:51:13 +0000
Message-ID: <42924.c402427995@nixpkgs.nixlore.dev>
In-Reply-To: <42924@nixpkgs.nixlore.dev>
References: <42924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42924#issuecomment-402427995
X-GitHub-Login: gavinrogers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda Before I open an issue with upstream, does it make sense to find out why the PATH seems mangled in the error message? The part that doesn't look right to me is ```bin'${PATH:+':'}$PATH``` at the end.
