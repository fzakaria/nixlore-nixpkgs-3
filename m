From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chefdk: 2.4.17 -> 4.2.0
Date: Fri, 09 Aug 2019 08:24:48 +0000
Message-ID: <65693.c519829914@nixpkgs.nixlore.dev>
In-Reply-To: <65693@nixpkgs.nixlore.dev>
References: <65693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65693#issuecomment-519829914
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on ```aarch64-linux```.

```
unf/table.hh:13539:25: error: narrowing conversion of '-89' from 'int' to 'char' inside { } [-Wnarrowing]
unf/table.hh:13539:25: error: narrowing conversion of '-104' from 'int' to 'char' inside { } [-Wnarrowing]
unf/table.hh:13539:25: error: narrowing conversion of '-25' from 'int' to 'char' inside { } [-Wnarrowing]
unf/table.hh:13539:25: error: narrowing conversion of '-82' from 'int' to 'char' inside { } [-Wnarrowing]
```
