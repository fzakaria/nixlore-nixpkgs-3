From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of md5 support for fixed-output derivations
Date: Fri, 07 Oct 2016 07:53:19 +0000
Message-ID: <4491.c252175988@nixpkgs.nixlore.dev>
In-Reply-To: <4491@nixpkgs.nixlore.dev>
References: <4491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4491#issuecomment-252175988
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c roger.

```
$ git grep "md5 ="|grep -v libreoffice|wc -l
75
```
