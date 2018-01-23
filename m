From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XDG_DATA_DIRS reinitalized to an incomplete value by zshenv
Date: Tue, 23 Jan 2018 21:13:15 +0000
Message-ID: <33219.c359932274@nixpkgs.nixlore.dev>
In-Reply-To: <33219@nixpkgs.nixlore.dev>
References: <33219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33219#issuecomment-359932274
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm curious if not the bash setup actually has the same problem. Could somebody who use zsh as login shell try the `EDITOR=vim bash -c 'echo $EDITOR'` command in a console login (i.e., not in an X session)?
