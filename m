From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make NixOS module to update apropos database
Date: Fri, 29 Nov 2019 03:34:52 +0000
Message-ID: <14472.c559648705@nixpkgs.nixlore.dev>
In-Reply-To: <14472@nixpkgs.nixlore.dev>
References: <14472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14472#issuecomment-559648705
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, it looks like the command in [the wiki page](https://nixos.wiki/wiki/Apropos) is broken:

```text
$ sudo su -l root -c mandb
Processing manual pages under /run/current-system/sw/share/man...
/run/current-system/sw/bin/mandb: warning: cannot create catdir /var/cache/man/nixos
/run/current-system/sw/bin/mandb: can't create index cache /var/cache/man/nixos/6356: No such file or directory
/run/current-system/sw/bin/mandb: can't update index cache /var/cache/man/nixos/6356: No such file or directory
done.
```
