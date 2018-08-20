From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ldc: 1.10.0 -> 1.11.0, dmd: 2.081.1 -> 2.081.2, dtools: 2.081.1 -> 2.081.2
Date: Mon, 20 Aug 2018 12:49:36 +0000
Message-ID: <45355.c414305055@nixpkgs.nixlore.dev>
In-Reply-To: <45355@nixpkgs.nixlore.dev>
References: <45355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45355#issuecomment-414305055
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While reviewing this I noticed that Literate is broken that was submitted by @RocketPuppy:

There are only 4 new commits to the repo at https://github.com/zyedidia/Literate/commits/master.
Current Nix package is at https://github.com/zyedidia/Literate/commit/23928d64bb19b5101dbcc794da6119beaf59f679.
The 4 new commits don't seem to be fixing any of the deprecation errors.

@zyedidia Could you please fix the compilation with newest compilers upstream?
