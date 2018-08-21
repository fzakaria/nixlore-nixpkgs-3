From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gf2x: disable hardware-specific code
Date: Tue, 21 Aug 2018 13:59:32 +0000
Message-ID: <45299.c414683947@nixpkgs.nixlore.dev>
In-Reply-To: <45299@nixpkgs.nixlore.dev>
References: <45299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45299#issuecomment-414683947
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It didn't make the error go away.  BTW, I expect there are a few more flags to disable by default, right?
```
  --enable-sse3           Turn on sse-3 code (default is yes)
  --enable-ssse3          Turn on ssse3 code (default is yes)
  --enable-sse41          Turn on sse-4.1 code (default is yes)
  --enable-pclmul         Turn on pclmul code (default is yes)
```
