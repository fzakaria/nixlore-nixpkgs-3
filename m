From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] petsc: init at 3.7.6
Date: Fri, 08 Sep 2017 13:29:10 +0000
Message-ID: <28368.c328103408@nixpkgs.nixlore.dev>
In-Reply-To: <28368@nixpkgs.nixlore.dev>
References: <28368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28368#issuecomment-328103408
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My WIP is here: https://github.com/Gricad/nix-ciment-channel/tree/master/ciment/petsc
It compiles but tests are failing... :-(
I fixed the petscmpiexec script (shebang + incorrect sed separator)

Update: now working (with openblasCompat), updated link above
