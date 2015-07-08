From: "svenkeidel" <svenkeidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isabelle: 2014 -> 2015
Date: Wed, 08 Jul 2015 18:28:50 +0000
Message-ID: <8510.c119689823@nixpkgs.nixlore.dev>
In-Reply-To: <8510@nixpkgs.nixlore.dev>
References: <8510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8510#issuecomment-119689823
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I working my way through the isabelle tutorial and came to the 4.2 "Document Preparation". The commands

```
isabelle mkroot -d MySession
isabelle build -D MySession
```

need latex to work properly, so I added texlive as a dependency.
