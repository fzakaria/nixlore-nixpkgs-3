From: "iv-nn" <iv-nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix node updater
Date: Fri, 28 Feb 2020 09:10:04 +0000
Message-ID: <81275.c592420633@nixpkgs.nixlore.dev>
In-Reply-To: <81275@nixpkgs.nixlore.dev>
References: <81275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81275#issuecomment-592420633
X-GitHub-Login: iv-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should probably have opened an issue to discuss this before. It looked like an easy fix but something else must be wrong since now the `composition-v*.nix` contains:
```
nodeEnv = import ../../../../home/user/src/nixpkgs/pkgs/development/node-packages/node-env.nix
```
I don't know enough about `node2nix` to find the issue.
