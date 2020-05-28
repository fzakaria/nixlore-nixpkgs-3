From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: oh-my-zsh prompt error
Date: Thu, 28 May 2020 13:02:00 +0000
Message-ID: <88088.c635335751@nixpkgs.nixlore.dev>
In-Reply-To: <88088@nixpkgs.nixlore.dev>
References: <88088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88088#issuecomment-635335751
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured out that it doesn't happen if I only run a command: 
```
$ zsh -c echo          
          
$ zsh
cdls:cd:1: no such file or directory: -q /nix/store/iypj5c9ja4k3ad24nrnqs6am4z2a30kj-oh-my-zsh-2020-05-16/share/oh-my-zsh
```
