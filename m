From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim: terminal command not working
Date: Fri, 09 Mar 2018 07:29:30 +0000
Message-ID: <27603.c371735314@nixpkgs.nixlore.dev>
In-Reply-To: <27603@nixpkgs.nixlore.dev>
References: <27603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27603#issuecomment-371735314
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jbaum98 I forgot to add the `-f` back then: `strace -f -e execve -o /tmp/trace nvim`
