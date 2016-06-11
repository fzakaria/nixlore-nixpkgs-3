From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] secp256k1: init (native lib, and python ffi bindings at 0.12.1)
Date: Sat, 11 Jun 2016 02:13:47 +0000
Message-ID: <15979.c225331286@nixpkgs.nixlore.dev>
In-Reply-To: <15979@nixpkgs.nixlore.dev>
References: <15979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15979#issuecomment-225331286
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I switched it back to `./autogen.sh`. Now the build error is:

```
/nix/store/zwcvckg82fc7spbjnip73pynxr5pz5xc-stdenv/setup: line 69: ./autogen.sh: Permission denied
```

Still quite confused.
