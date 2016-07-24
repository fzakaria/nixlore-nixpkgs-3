From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Something between 125ffff..d458029 broke xterm
Date: Sun, 24 Jul 2016 17:07:23 +0000
Message-ID: <17170.c234788993@nixpkgs.nixlore.dev>
In-Reply-To: <17170@nixpkgs.nixlore.dev>
References: <17170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17170#issuecomment-234788993
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried with your ftplugin settings and `:set ft=mail`, could you try with `strace vim /tmp/nonexistant` and post the logs on crash?
