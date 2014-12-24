From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim segfaults when executing python command
Date: Wed, 24 Dec 2014 20:10:56 +0000
Message-ID: <5457.c68072367@nixpkgs.nixlore.dev>
In-Reply-To: <5457@nixpkgs.nixlore.dev>
References: <5457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5457#issuecomment-68072367
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The vimnox patch is older (source
https://code.google.com/r/yukihironakadaira-vim-cmdsrv-nox/), it looks
like it fails with default python. The default branch doesn't provide
updates - I didn't look for other branches

Thus the true fix might require digging into Vim's code and update the
nox patch which I cannot afford at the moment. neovim might be upstream
anyway.
