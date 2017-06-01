From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvm-4/clang-4: Build and install man pages
Date: Thu, 01 Jun 2017 11:02:35 +0000
Message-ID: <25921.c305461356@nixpkgs.nixlore.dev>
In-Reply-To: <25921@nixpkgs.nixlore.dev>
References: <25921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25921#issuecomment-305461356
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, I'm not convinced that tiny outputs without extra dependencies are worth splitting.
```
$ du -hs ./result-man/
12K     ./result-man/
```

EDIT: well, if there was some use case for having the man pages *without* the rest, that would be a very good reason.  At least in general I fail to see use cases for having documentation without the documented thing itself.
