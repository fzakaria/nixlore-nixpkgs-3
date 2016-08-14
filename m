From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-not-found.pl: don't rely on Config.pm anymore
Date: Sun, 14 Aug 2016 12:50:47 +0000
Message-ID: <17715.c239671983@nixpkgs.nixlore.dev>
In-Reply-To: <17715@nixpkgs.nixlore.dev>
References: <17715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17715#issuecomment-239671983
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see now, Perl uses same arch syntax as we do:

```
$ perl -e 'use Config; print $Config{myarchname}'
x86_64-linux
```
