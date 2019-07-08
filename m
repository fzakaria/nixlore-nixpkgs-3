From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins: Init various coc extension plugins
Date: Mon, 08 Jul 2019 19:11:01 +0000
Message-ID: <64426.c509354047@nixpkgs.nixlore.dev>
In-Reply-To: <64426@nixpkgs.nixlore.dev>
References: <64426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64426#issuecomment-509354047
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@malob It's not necessarily a lot of effort. E.g. for `coc-go` something as simple as https://github.com/NixOS/nixpkgs/pull/64426/commits/1eb975cd684340a692dbd691ef7963c3f8ecf303 should be sufficient.

`coc-nvim` is quite an exception really since there we actually want to version it.
