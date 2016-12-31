From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nrpl: init at 20150521
Date: Sat, 31 Dec 2016 11:37:26 +0000
Message-ID: <21520.c269861239@nixpkgs.nixlore.dev>
In-Reply-To: <21520@nixpkgs.nixlore.dev>
References: <21520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21520#issuecomment-269861239
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works here:

```
> hi
Hint: nrpltmp [Processing]
nrpltmp.nim(1, 1) Error: undeclared identifier: 'hi'
> ^CSIGINT: Interrupted by Ctrl-C.
```

Very odd indeed. I'll take a look tomorrow.
