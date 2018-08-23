From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.camlp5: 7.05 -> 7.06
Date: Thu, 23 Aug 2018 17:52:55 +0000
Message-ID: <45326.c415510282@nixpkgs.nixlore.dev>
In-Reply-To: <45326@nixpkgs.nixlore.dev>
References: <45326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45326#issuecomment-415510282
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45326&attempt_id=dee342dd-65fd-406c-a941-8f2f3c66b3dd)

The following builds were skipped because they don't evaluate on aarch64-linux: ocamlPackages.camlp5

Partial log (click to expand)
```
Cannot nix-instantiate `ocamlPackages.camlp5' because:
error: attribute 'camlp5' in selection path 'ocamlPackages.camlp5' not found

```
