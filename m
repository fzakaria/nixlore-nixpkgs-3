From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mailpile now available as 1.0rc1
Date: Sat, 09 Sep 2017 15:49:09 +0000
Message-ID: <28111.c328285432@nixpkgs.nixlore.dev>
In-Reply-To: <28111@nixpkgs.nixlore.dev>
References: <28111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28111#issuecomment-328285432
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point!

One problem:
```
$ nix-env -f https://pub.yori.cc/mailpile.tar -i
downloading ‘https://pub.yori.cc/mailpile.tar’... [0/0 KiB, 0.0 KiB/s]
unpacking ‘https://pub.yori.cc/mailpile.tar’...
installing ‘mailpile-1.0rc1’
error: invalid character ‘/’ in name ‘Mailpile-release/1.0-src’
(use ‘--show-trace’ to show detailed location information)
```
