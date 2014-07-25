From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs tramp sudo does not work
Date: Fri, 25 Jul 2014 09:36:05 +0000
Message-ID: <3368.c50128020@nixpkgs.nixlore.dev>
In-Reply-To: <3368@nixpkgs.nixlore.dev>
References: <3368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3368#issuecomment-50128020
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is some `journalctl` output:

``` bash
$ journalctl -xn
Jul 25 11:16:16 nixos sudo[28392]: cassou : TTY=pts/5 ; PWD=/tmp ; USER=root ; COMMAND=/run/current-system/sw/bin/bash
Jul 25 11:16:16 nixos sudo[28392]: pam_unix(sudo:session): session opened for user root by (uid=0)
Jul 25 11:16:57 nixos sudo[28392]: pam_unix(sudo:session): session closed for user root
```
