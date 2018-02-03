From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] qcachegrind: fix build
Date: Sat, 03 Feb 2018 14:06:50 +0000
Message-ID: <34552.c362810452@nixpkgs.nixlore.dev>
In-Reply-To: <34552@nixpkgs.nixlore.dev>
References: <34552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34552#issuecomment-362810452
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pointing this out.

The issue is a faulty version check in `qcg.pro`. Upstream already has a patch for this.
Pushed a fix in https://github.com/NixOS/nixpkgs/commit/97be994d6a2a328e85bdb4cb99397a33ef5292cc
