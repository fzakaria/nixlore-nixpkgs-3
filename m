From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Ssreflect: install the documentation
Date: Fri, 12 Jun 2015 13:15:29 +0000
Message-ID: <8044.c111488391@nixpkgs.nixlore.dev>
In-Reply-To: <8044@nixpkgs.nixlore.dev>
References: <8044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8044#issuecomment-111488391
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is not “work in progress”. Travis failure reads:

```
make[1]: *** [src/SemChecker.vo] Killed
```

I guess this means that it runs out of memory.

It builds fine locally.
