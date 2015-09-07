From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ruby: bundle != bundler
Date: Mon, 07 Sep 2015 13:41:58 +0000
Message-ID: <8619.c138303184@nixpkgs.nixlore.dev>
In-Reply-To: <8619@nixpkgs.nixlore.dev>
References: <8619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8619#issuecomment-138303184
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That looks like fun:

```
$ ls -la $(which bundle)
-r-xr-xr-x 1 root nixbld 511  1. Jan 1970  /nix/store/yfcppfmkdnd7xgi9wnc3mxkibcsp8ziz-bundler-1.10.5/bin/bundle

$ ls -la $(which bundler)
-r-xr-xr-x 1 root nixbld 283  1. Jan 1970  /nix/store/yfcppfmkdnd7xgi9wnc3mxkibcsp8ziz-bundler-1.10.5/bin/bundler
```

Maybe this issue was fixed already? I'm not sure here...
