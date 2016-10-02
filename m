From: "loskutov" <loskutov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zsh-syntax-highlighting: init at 0.4.1
Date: Sun, 02 Oct 2016 22:24:16 +0000
Message-ID: <19179.c251000329@nixpkgs.nixlore.dev>
In-Reply-To: <19179@nixpkgs.nixlore.dev>
References: <19179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19179#issuecomment-251000329
X-GitHub-Login: loskutov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It also requires something like `source /run/current-system/sw/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh` in `programs.zsh.interactiveShellInit` to work. Is it a good idea to leave a comment about it, or add an entry to `config.programs.zsh`, or do something else?
