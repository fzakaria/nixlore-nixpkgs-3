From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: create a fetchpypi function thats using blake2b for the crypto hash (python)
Date: Mon, 09 Jan 2017 00:59:39 +0000
Message-ID: <21637.c271195280@nixpkgs.nixlore.dev>
In-Reply-To: <21637@nixpkgs.nixlore.dev>
References: <21637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21637#issuecomment-271195280
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have some nix expressions for creating python packages from a custom index, this uses pip with [`--require-hashes`](https://pip.pypa.io/en/stable/reference/pip_install/#require-hashes) to handle the downloads. I could probably generalise this a bit to create a `fetchpypi` function that only needs a sha and pypi index.
