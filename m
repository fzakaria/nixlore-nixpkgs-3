From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git-annex cannot build with the latest haskellNG + 7.10
Date: Thu, 23 Apr 2015 19:15:49 +0000
Message-ID: <7527.c95689515@nixpkgs.nixlore.dev>
In-Reply-To: <7527@nixpkgs.nixlore.dev>
References: <7527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7527#issuecomment-95689515
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, similar problems exist on Linux. IMHO the best way to remedy the situation is to report those issues upstream and/or to submit patches to the respective package authors to help them fix the problems with GHC 7.10.1. I don't believe that we should try to solve this is in isolation in Nixpkgs since none of those problems are specific to Nix.
