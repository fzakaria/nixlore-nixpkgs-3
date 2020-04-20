From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages: Refactor `lib` and expression for related packages
Date: Mon, 20 Apr 2020 20:47:41 +0000
Message-ID: <85324.c616800419@nixpkgs.nixlore.dev>
In-Reply-To: <85324@nixpkgs.nixlore.dev>
References: <85324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85324#issuecomment-616800419
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it might be time to update to node 12 anyway (newest LTS). Elm compiler itself uses `nodejs` package which seems to be still 10 version. This upgrade concerns only packages using node2nix. I'm keeping it in a separate commit. See [commit message](https://github.com/NixOS/nixpkgs/pull/85324/commits/97da55822d66013e5039fb220ae53c28efef5792)
