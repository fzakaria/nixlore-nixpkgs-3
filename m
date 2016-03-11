From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs: Made git-crypt installable
Date: Fri, 11 Mar 2016 19:10:42 +0000
Message-ID: <13841.c195502941@nixpkgs.nixlore.dev>
In-Reply-To: <13841@nixpkgs.nixlore.dev>
References: <13841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13841#issuecomment-195502941
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git-crypt is already installable via `pkgs.gitAndTools.git-crypt` or by its name `git-crypt`.

```
nix-env -iA gitAndTools.git-crypt
nix-env -i git-crypt
```
