From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang: fix install on Darwin
Date: Tue, 17 Apr 2018 16:25:24 +0000
Message-ID: <39038.c382055292@nixpkgs.nixlore.dev>
In-Reply-To: <39038@nixpkgs.nixlore.dev>
References: <39038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39038#issuecomment-382055292
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- This is a pretty straightforward change and I also wanted to apply 9ee69c27c9b300154f1b26c1c21737cf000656cf which modifies clang.
- We should be good. Staging will pick up the commit soon, and we'll verify that no regressions are introduced in Hydra: https://hydra.nixos.org/jobset/nixpkgs/staging. I'll follow the status there and we can always revert it if there are problems.
- 7b73c7f is just applying the change to older LLVMs.
