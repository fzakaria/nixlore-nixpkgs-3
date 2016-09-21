From: "winksaville" <winksaville@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update vim_configurable to vim 8.0005
Date: Wed, 21 Sep 2016 21:01:23 +0000
Message-ID: <18801.c248741777@nixpkgs.nixlore.dev>
In-Reply-To: <18801@nixpkgs.nixlore.dev>
References: <18801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18801#issuecomment-248741777
X-GitHub-Login: winksaville
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@groxxda, but doen't `(config.vim.darwin or true)` always evaluate to true and would therefore appear to me to be unnecessary. And regarding removing `optional` that's trivial but doing much beyond that is going to get me into trouble with you guys.

@LnL7, python can support python as an interpreter although I've never used it, see [here](http://stackoverflow.com/questions/4104202/what-is-the-vim-feature-enable-pythoninterp) and [here](https://zerokspot.com/weblog/2009/02/21/getting-to-know-vims-python-interface/) for instance. So I'm guessing if you install vim using nix is that vim should use nix's version of python not some random version installed on the platform. But as I said, I'm just guessing.
