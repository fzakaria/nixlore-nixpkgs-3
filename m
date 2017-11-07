From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lmms-1.1.90 crashes after reinstall
Date: Tue, 07 Nov 2017 21:34:27 +0000
Message-ID: <21668.c342629804@nixpkgs.nixlore.dev>
In-Reply-To: <21668@nixpkgs.nixlore.dev>
References: <21668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21668#issuecomment-342629804
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please build a new version and check if the issue still persists:

```
$ nix-build https://github.com/NixOS/nixpkgs/archive/15e42939cc96c4c2616c9c0222d49a134197dd5b.tar.gz -A lmms
$ result/bin/lmms
```
