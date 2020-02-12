From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim fails to build on master (due to lua / luarocks)
Date: Wed, 12 Feb 2020 22:36:49 +0000
Message-ID: <79870.c585453437@nixpkgs.nixlore.dev>
In-Reply-To: <79870@nixpkgs.nixlore.dev>
References: <79870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79870#issuecomment-585453437
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

updating luv is definitely worth a try as their build system required us to do some contortions. Hopefully they've since then made some changes that improve things.
