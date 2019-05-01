From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atomicparsley: fix cross
Date: Wed, 01 May 2019 22:00:37 +0000
Message-ID: <60678.r232776382@nixpkgs.nixlore.dev>
In-Reply-To: <60678@nixpkgs.nixlore.dev>
References: <60678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60678#pullrequestreview-232776382
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

- This should just be done on cross building
- Setting ac_cv_func_malloc_0_nonnull and ac_cv_func_realloc_0_nonnull like here is more obvious: https://github.com/NixOS/nixpkgs/blob/e99d715a56f4afd5c955484c7ad488d7a8f0383a/pkgs/tools/filesystems/nilfs-utils/default.nix#L40-L43
