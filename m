From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buku: Enabled tests and added shell completion
Date: Thu, 29 Jun 2017 16:10:31 +0000
Message-ID: <26968.c312015401@nixpkgs.nixlore.dev>
In-Reply-To: <26968@nixpkgs.nixlore.dev>
References: <26968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26968#issuecomment-312015401
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a debian machine I get

```
these derivations will be built:
  /nix/store/lls7dzqxs0dzlcqfwza376mphh41fqmd-shell.drv
building path(s) ‘/nix/store/1z6hvdphwvazy05fjn3g69a10m757lgq-shell’
builder for ‘/nix/store/lls7dzqxs0dzlcqfwza376mphh41fqmd-shell.drv’ failed to produce output path ‘/nix/store/1z6hvdphwvazy05fjn3g69a10m757lgq-shell’
error: build of ‘/nix/store/lls7dzqxs0dzlcqfwza376mphh41fqmd-shell.drv’ failed
```

And I don't know whether this is related or so...
