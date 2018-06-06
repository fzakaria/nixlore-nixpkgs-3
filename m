From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Warnings about uninitialized variables during GRUB install
Date: Wed, 06 Jun 2018 09:45:20 +0000
Message-ID: <8876.c395010972@nixpkgs.nixlore.dev>
In-Reply-To: <8876@nixpkgs.nixlore.dev>
References: <8876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8876#issuecomment-395010972
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot reproduce on NixOS 18.03.132192.ce0d9d638de (Impala):

```
$ sudo nixos-rebuild boot
...
updating GRUB 2 menu...
(no more output, success)
```
