From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: macOS 10.14 Mojave
Date: Fri, 29 Jun 2018 18:37:42 +0000
Message-ID: <42719.c401439175@nixpkgs.nixlore.dev>
In-Reply-To: <42719@nixpkgs.nixlore.dev>
References: <42719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42719#issuecomment-401439175
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only issue I have encountered so far is this during the linking of `Setup.hs` when building `stack`:

```
/nix/store/rx9pn9766x6w2xqm1gnwm0sfddflmdk1-clang-wrapper-5.0.2/bin/cc: line 183: /nix/store/d6jmw4m66b23ka02ir5y0f5p33adg27i-clang-5.0.2/bin/clang: Argument list too long
```

but I am not sure if this is specifically related to Mojave or comes from some other changes in master.
