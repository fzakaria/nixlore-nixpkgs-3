From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc-2.30 libraries link to glibc-2.27
Date: Sun, 14 Mar 2021 10:41:56 +0000
Message-ID: <84043.c798884751@nixpkgs.nixlore.dev>
In-Reply-To: <84043@nixpkgs.nixlore.dev>
References: <84043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84043#issuecomment-798884751
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be a problem with Nim-lang. `nix run nimble#about` completes on NixOS built frome a recent `master` but fails on NixOS built from `release-20.09`.
