From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC5 Build Failure [Darwin]
Date: Fri, 04 Aug 2017 03:33:24 +0000
Message-ID: <27889.c320147531@nixpkgs.nixlore.dev>
In-Reply-To: <27889@nixpkgs.nixlore.dev>
References: <27889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27889#issuecomment-320147531
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
093cc00cdd9d8cf31ecce5bc1dd3645c460a1b98 is the first bad commit
commit 093cc00cdd9d8cf31ecce5bc1dd3645c460a1b98
Author: John Ericson <John.Ericson@Obsidian.Systems>
Date:   Mon Jun 26 01:17:09 2017 -0400

    cc-wrapper: Always export environment variables for binutils

    Before, this only happened when cross compiling.

:040000 040000 d52da81f6c99fab1d1dac403d021ba5f0e7292cd 7faa156a6bb81603f41ffcf27fc0cf44a3bc0eb9 M	pkgs
```
093cc00cdd9d8cf31ecce5bc1dd3645c460a1b98
git-bisect is pretty neat
