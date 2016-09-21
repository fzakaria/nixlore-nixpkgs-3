From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boost155 broken on darwin/OSX
Date: Wed, 21 Sep 2016 17:38:06 +0000
Message-ID: <17759.c248686336@nixpkgs.nixlore.dev>
In-Reply-To: <17759@nixpkgs.nixlore.dev>
References: <17759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17759#issuecomment-248686336
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the following produces the same error,

```
> nix-shell -p stdenv
> as
```

This looks like it may well be a bug in the `stdenv` or with `clang`, but it's not clear why it would prevent `boost155` from working when, for example, `boost160` does work.
