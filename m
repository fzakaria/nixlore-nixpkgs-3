From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim: terminal command not working
Date: Tue, 25 Jul 2017 12:00:19 +0000
Message-ID: <27603.c317715901@nixpkgs.nixlore.dev>
In-Reply-To: <27603@nixpkgs.nixlore.dev>
References: <27603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27603#issuecomment-317715901
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the following trace `/tmp/trace` would be interesting:

```
strace -e execve -o /tmp/trace neovim
```
