From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapQtAppsHook: use `patchelf --print-interpreter` instead of `isELFExec`
Date: Wed, 18 Sep 2019 15:25:41 +0000
Message-ID: <68513.c532736621@nixpkgs.nixlore.dev>
In-Reply-To: <68513@nixpkgs.nixlore.dev>
References: <68513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68513#issuecomment-532736621
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this mean we should remove isELFExec and isELFDyn? It looks to me like they are not accurate enough to be useful.
