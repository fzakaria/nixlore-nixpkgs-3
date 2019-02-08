From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Keybase updates
Date: Fri, 08 Feb 2019 03:10:29 +0000
Message-ID: <55428.c461676391@nixpkgs.nixlore.dev>
In-Reply-To: <55428@nixpkgs.nixlore.dev>
References: <55428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55428#issuecomment-461676391
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace it worked well without it. It built correctly and the gui behaved just fine.

```
$ nix-shell -p nur.repos.kalbasit.nix-verify --run 'nix-verify -I nixpkgs=`pwd` -A keybase-gui
```
