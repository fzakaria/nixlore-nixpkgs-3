From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape: disable parallelBuilding to avoid non-deterministic failure
Date: Fri, 18 May 2018 13:36:33 +0000
Message-ID: <40717.c390209218@nixpkgs.nixlore.dev>
In-Reply-To: <40717@nixpkgs.nixlore.dev>
References: <40717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40717#issuecomment-390209218
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively you may just delete the `enableParallelBuilding` line, since it is automatically enabled by cmake, and not enabled with plain make.
