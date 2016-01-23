From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not gpg-sign git commits as git doesn't find `gpg`
Date: Sat, 23 Jan 2016 19:18:28 +0000
Message-ID: <12551.c174213748@nixpkgs.nixlore.dev>
In-Reply-To: <12551@nixpkgs.nixlore.dev>
References: <12551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12551#issuecomment-174213748
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``` bash
$ gpg2 --list-keys mail@beyermatthias.de
gpg: NOTE: THIS IS A DEVELOPMENT VERSION!
gpg: It is only intended for test purposes and should NOT be
gpg: used in a production environment or with production keys!
pub   rsa4096/20CA0F94 2013-07-11
uid      [  ultimativ] Matthias Beyer (Key für mail@beyermatthias.de) <mail@beyermatthias.de>
sub   rsa4096/8BD3FCD1 2013-07-11
sub   rsa4096/7ED56B25 2016-01-22
```
