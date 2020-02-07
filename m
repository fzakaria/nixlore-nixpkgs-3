From: "eonpatapon" <eonpatapon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] New package : fluxboxlauncher
Date: Fri, 07 Feb 2020 07:37:52 +0000
Message-ID: <78492.c583270858@nixpkgs.nixlore.dev>
In-Reply-To: <78492@nixpkgs.nixlore.dev>
References: <78492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78492#issuecomment-583270858
X-GitHub-Login: eonpatapon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems forgot to update the `sha256`:

```
hash mismatch in fixed-output derivation '/nix/store/34p534ifdq236qmmgs3c1dgvn2bj3ila-source':
  wanted: sha256:196k2lv03has2q5sr2bxxdnlyyvr8sr9hvn9az2x73n83mbmc7qb
  got:    sha256:024h1dk0bhc5s4dldr6pqabrgcqih9p8cys5lqgkgz406y4vyzvf
```
