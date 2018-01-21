From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RDY] Add skim and its vim plugin
Date: Sun, 21 Jan 2018 15:13:54 +0000
Message-ID: <33561.c359255401@nixpkgs.nixlore.dev>
In-Reply-To: <33561@nixpkgs.nixlore.dev>
References: <33561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33561#issuecomment-359255401
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any news on this?

It's a very useful pkg, as you can make an interactive grep with it:
```
alias fzg="sk -i -c 'rg --smart-case --color always --line-number '{}'' --preview '~/.local/bin/fzg_preview.sh {0}' --ansi --reverse --bind 'alt-z:toggle-preview,alt-a:toggle-all,ctrl-a:select-all' --multi --exact --no-height --color=light"
```
