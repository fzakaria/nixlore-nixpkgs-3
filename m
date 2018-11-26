From: "ranjanibrickx" <ranjanibrickx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.postgresql-libpq fails to link on Darwin
Date: Mon, 26 Nov 2018 22:16:37 +0000
Message-ID: <50902.c441821036@nixpkgs.nixlore.dev>
In-Reply-To: <50902@nixpkgs.nixlore.dev>
References: <50902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50902#issuecomment-441821036
X-GitHub-Login: ranjanibrickx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue as well.

```
nix-info -m
 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.7.0, macOS 10.13.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(ranjanin): `"darwin, nixpkgs-19.03pre159739.3ae0407d3c9"`
 - channels(root): `"nixpkgs-19.03pre158225.fccfc775d11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
