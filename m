From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox-image module: add virtualBoxImage
Date: Sun, 28 Aug 2016 13:48:56 +0000
Message-ID: <17587.c242975860@nixpkgs.nixlore.dev>
In-Reply-To: <17587@nixpkgs.nixlore.dev>
References: <17587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17587#issuecomment-242975860
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I updated the PR to use multiple outputs but there are some conflicts that I am not sure how to deal with as OVA generation doesn't work anymore.

```
$ nix-build -A ova nixos/release.nix
error: value is a function while a set was expected, at /home/eric/Projects/nixos/nixpkgs/lib/modules.nix:128:29
```

@obadz Has the command to build the OVA changed?
