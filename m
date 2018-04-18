From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-manpages fails to build on master
Date: Wed, 18 Apr 2018 02:13:24 +0000
Message-ID: <39090.c382224488@nixpkgs.nixlore.dev>
In-Reply-To: <39090@nixpkgs.nixlore.dev>
References: <39090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39090#issuecomment-382224488
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, the patch results in:
```
<xsl:stylesheet exclude-result-prefixes="d"
                xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
                xmlns:d="http://docbook.org/ns/docbook"
                xmlns:str="http://exslt.org/strings"
                exclude-result-prefixes="str"
                version="1.0">
```
I'm not familiar enough with this stuff to suggest a fix, but removing the duplicate attribute unblocked me.
