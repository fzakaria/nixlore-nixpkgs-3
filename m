From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mathematica: build fails when sandbox is enabled
Date: Sun, 11 Aug 2019 16:31:38 +0000
Message-ID: <66123.c520241702@nixpkgs.nixlore.dev>
In-Reply-To: <66123@nixpkgs.nixlore.dev>
References: <66123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66123#issuecomment-520241702
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce this error here. My environment is like this:

```
$ nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.46, NixOS, 19.03.git.3769819 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

I checked out nixpkgs `57d6508` and tried to install Mathematica from it, and it succeeded.
