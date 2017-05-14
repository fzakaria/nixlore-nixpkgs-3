From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No ipfs repo found after nixos-rebuild
Date: Sun, 14 May 2017 11:14:12 +0000
Message-ID: <25759.c301305425@nixpkgs.nixlore.dev>
In-Reply-To: <25759@nixpkgs.nixlore.dev>
References: <25759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25759#issuecomment-301305425
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please try:

```
services.ipfs.dataDir = "/var/lib/ipfs/.ipfs/";
```
