From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchzip: respect the `name` argument
Date: Sun, 19 Jul 2015 14:46:01 +0000
Message-ID: <8795.c122667392@nixpkgs.nixlore.dev>
In-Reply-To: <8795@nixpkgs.nixlore.dev>
References: <8795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8795#issuecomment-122667392
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WAIT WUT

It totally looks like the error is caused by the line:

```
#renamed="$TMPDIR/${baseNameOf name}"
```

Yes. It is commented out. But when I remove it, the error goes away…
