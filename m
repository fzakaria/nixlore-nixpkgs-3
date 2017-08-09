From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use of `throw` in all-packages.nix breaks nix-build with almost no information given
Date: Wed, 09 Aug 2017 18:57:19 +0000
Message-ID: <28076.c321349317@nixpkgs.nixlore.dev>
In-Reply-To: <28076@nixpkgs.nixlore.dev>
References: <28076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28076#issuecomment-321349317
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before the `throw` change, it appears I would get:

```
error: assertion failed at /Users/johnw/.nix-defexpr/nixpkgs-next/pkgs/games/adom/default.nix:4:1
```

So I guess `nix-build` never worked without `-A`.
