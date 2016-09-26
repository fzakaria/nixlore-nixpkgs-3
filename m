From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix shell fails on borgbackup checkout - impure compile target?
Date: Mon, 26 Sep 2016 18:58:28 +0000
Message-ID: <18970.c249664035@nixpkgs.nixlore.dev>
In-Reply-To: <18970@nixpkgs.nixlore.dev>
References: <18970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18970#issuecomment-249664035
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with
```
$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"16.09beta430.c4469ed"
```
and your suggestion i get the same error as before :/
