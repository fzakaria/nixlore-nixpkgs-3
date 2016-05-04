From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-neovim: 0.0.38 -> 0.1.7
Date: Wed, 04 May 2016 22:03:56 +0000
Message-ID: <14958.c217017736@nixpkgs.nixlore.dev>
In-Reply-To: <14958@nixpkgs.nixlore.dev>
References: <14958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14958#issuecomment-217017736
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
The log length has exceeded the limit of 4 MB (this usually means that
 the test suite is raising the same exception over and over).
```

Locally the following succeeds:

```
nix-build -A neovim-pygui -A python27Packages.neovim -A neovim-qt -A neovim ~/nixpkgs
```

Only _caveat_: I did have to disable the neovim python package for python3.5 for this to succeed. I have no idea what the python build problem is all about ;(
