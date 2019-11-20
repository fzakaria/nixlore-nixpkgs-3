From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins.coc-prettier: Add override
Date: Wed, 20 Nov 2019 19:29:20 +0000
Message-ID: <72506.r320212341@nixpkgs.nixlore.dev>
In-Reply-To: <72506@nixpkgs.nixlore.dev>
References: <72506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72506#pullrequestreview-320212341
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please also change the commit history so that it's not broken if at a particular commit (you reference nodePackages.coc-prettier before it was added)

the history should reflect:
```
nodePackages.coc-prettier: init
vimPlugins.overrides: add coc-prettier
neovim: use TMPDIR as home during initilizaiton
```
