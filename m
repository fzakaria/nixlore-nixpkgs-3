From: "cresh" <cresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Upgrading_to_git-MASTER_on_Mac_OS_X_gives_me_"unknown_pre-b?= =?utf-8?q?uild_hook_command_=E2=80=98=E2=80=99"?=
Date: Tue, 29 Dec 2015 19:40:39 +0000
Message-ID: <11632.c167861979@nixpkgs.nixlore.dev>
In-Reply-To: <11632@nixpkgs.nixlore.dev>
References: <11632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11632#issuecomment-167861979
X-GitHub-Login: cresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just ran into this after pulling today:

```
> nix-env -iA nixUnstable --option build-use-chroot false
replacing old ‘nix-1.11pre4273_71039be’
installing ‘nix-1.11pre4334_7431932’
these derivations will be built:
[...]
  /nix/store/9c2as0ahhvy88s8j0hisij88arl419n1-nix-1.11pre4334_7431932.drv
building path(s) ‘/nix/store/jpxrfhxwrw1vjw5qjkbr84sdq2hvwcpd-stdenv-darwin-boot-0’
error: unknown pre-build hook command ‘’
```
