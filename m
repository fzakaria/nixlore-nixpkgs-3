From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Vim node packages
Date: Mon, 06 Apr 2020 19:32:49 +0000
Message-ID: <84225.c609993469@nixpkgs.nixlore.dev>
In-Reply-To: <84225@nixpkgs.nixlore.dev>
References: <84225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84225#issuecomment-609993469
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

really wish we had a good node vendoring solution, I'm not a big fan of the large deps.nix:
```
 11,712 pkgs/misc/vim-plugins/node-packages.nix 
```
