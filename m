From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/azure: revamp, make it easy to do ongoing maintenance
Date: Wed, 11 Sep 2019 11:02:38 +0000
Message-ID: <62635.c530331585@nixpkgs.nixlore.dev>
In-Reply-To: <62635@nixpkgs.nixlore.dev>
References: <62635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62635#issuecomment-530331585
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
bash-3.2$ ./images-ensure.sh
./images-ensure.sh: line 13: syntax error near unexpected token `&'
```

It turns out the shell on macOS is *really* old but I now get

```
sh-3.2$ ./images-ensure.sh
unpacking 'https://github.com/nixos/nixpkgs/archive/606306e0eaacdaba1d3ada33485ae4cb413faeb5.tar.gz'...
error: cannot coerce a list to a string, at /nix/store/fn7rjrsjb8xbllfdvpbfz0riir2xcqn5-source/lib/modules.nix:109:60
```
