From: "dmjio" <dmjio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miso: init at 0.2.0.0
Date: Wed, 12 Jul 2017 14:50:54 +0000
Message-ID: <27322.c314794110@nixpkgs.nixlore.dev>
In-Reply-To: <27322@nixpkgs.nixlore.dev>
References: <27322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27322#issuecomment-314794110
X-GitHub-Login: dmjio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be working on nixos (w/ `useSandbox`)

```
nix-repl> :b haskell.packages.ghcjs.miso
warning: you did not specify ‘--add-root’; the result might be removed by the garbage collector
/nix/store/1p3p5yc4chkmbmxylb8djq9jg3dmqsp7-miso-0.2.0.0

this derivation produced the following outputs:
  out -> /nix/store/1p3p5yc4chkmbmxylb8djq9jg3dmqsp7-miso-0.2.0.0
```
