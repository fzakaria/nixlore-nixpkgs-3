From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wrapPythonProgram: use site.addsitedir instead of PYTHONPATH
Date: Fri, 16 Sep 2016 16:42:33 +0000
Message-ID: <17749.c247648984@nixpkgs.nixlore.dev>
In-Reply-To: <17749@nixpkgs.nixlore.dev>
References: <17749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17749#issuecomment-247648984
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-channel --update
downloading Nix expressions from ‘https://nixos.org/releases/nixos/16.09/nixos-16.09beta264.aadcffc//nixexprs.tar.xz’...
downloading ‘https://nixos.org/releases/nixos/16.09/nixos-16.09beta264.aadcffc//nixexprs.tar.xz’... [3776/8658 KiB, 3355.2 KiB/s]
downloading Nix expressions from ‘https://nixos.org/releases/nixpkgs/nixpkgs-17.03pre91280.b32252d//nixexprs.tar.xz’...
downloading ‘https://nixos.org/releases/nixpkgs/nixpkgs-17.03pre91280.b32252d//nixexprs.tar.xz’... [3520/7663 KiB, 3355.2 KiB/s]
unpacking channels...
```

is this perhaps an issue with the channel lagging behind the branch?
