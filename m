From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp: 0.13.0 -> 0.14.1
Date: Wed, 07 Aug 2019 14:53:13 +0000
Message-ID: <66247.c519132945@nixpkgs.nixlore.dev>
In-Reply-To: <66247@nixpkgs.nixlore.dev>
References: <66247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66247#issuecomment-519132945
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes pyarrow build, which was recently broken https://hydra.nixos.org/job/nixpkgs/trunk/python37Packages.pyarrow.x86_64-linux
Had to update python27Packages.awkward to unbreak its build. cc @costrouc
Also python37Packages.ibis-framework fails, but for unrelated reason.

@GrahamcOfBorg build arrow-cpp python2Packages.pyarrow python3Packages.pyarrow
