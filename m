From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vim-plugins: rewrite updater
Date: Sun, 09 Sep 2018 21:57:08 +0000
Message-ID: <46394.c419747957@nixpkgs.nixlore.dev>
In-Reply-To: <46394@nixpkgs.nixlore.dev>
References: <46394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46394#issuecomment-419747957
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How can the `update.py` script itself be accessed? Is it in the repository?
`git ls-tree 484e180 pkgs/misc/vim-plugins -r | rg 'update.py'` returns 0 results.
Am I missing something?
