From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang is slow on NixOS
Date: Mon, 10 Oct 2016 20:30:59 +0000
Message-ID: <19195.c252737664@nixpkgs.nixlore.dev>
In-Reply-To: <19195@nixpkgs.nixlore.dev>
References: <19195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19195#issuecomment-252737664
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't seem to apply to Darwin:

```
[nix-shell:~/clangtest]$ time -p /usr/bin/clang test.c
real 0.06
user 0.04
sys 0.01

[nix-shell:~/clangtest]$ time -p clang test.c
real 0.06
user 0.03
sys 0.02

```
