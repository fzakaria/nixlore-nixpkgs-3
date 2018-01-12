From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /etc/zshrc overrides environment variables like HISTFILE with "history defaults"
Date: Fri, 12 Jan 2018 22:32:52 +0000
Message-ID: <33797.c357372908@nixpkgs.nixlore.dev>
In-Reply-To: <33797@nixpkgs.nixlore.dev>
References: <33797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33797#issuecomment-357372908
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`HISTFILE` is supposed to be set in `/etc/zshrc` and `~/.zshrc`, since these are the files being sourced for interactive shells, which is when you'll want to have history. Read the `STARTUP/SHUTDOWN FILES` section in `man 1 zsh`. Thanks to the folks in #zsh for answering my questions regarding this.
