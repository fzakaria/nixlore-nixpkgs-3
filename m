From: "olejorgenb" <olejorgenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-terminal: new windows doesn't inherit working directory of current terminal
Date: Mon, 21 May 2018 20:02:05 +0000
Message-ID: <40878.c390765513@nixpkgs.nixlore.dev>
In-Reply-To: <40878@nixpkgs.nixlore.dev>
References: <40878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40878#issuecomment-390765513
X-GitHub-Login: olejorgenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does after sourcing the vte.sh file so I assume it's intended. I'll check on an other system when I get the chance. 

I get the same behavior with new tabs (does not preserve $PWD when vte.sh is not sourced)

Can you check the content of `$PROMPT_COMMAND` (bash) or `$precmd_functions` (zsh)?
