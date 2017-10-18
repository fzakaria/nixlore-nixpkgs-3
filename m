From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Update to Mariadb 10.2
Date: Wed, 18 Oct 2017 18:33:11 +0000
Message-ID: <30546.c337686425@nixpkgs.nixlore.dev>
In-Reply-To: <30546@nixpkgs.nixlore.dev>
References: <30546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30546#issuecomment-337686425
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably better base this on staging.  If so, rather sooner than later to save some rebuild in the testing jobset as well.
```
Estimating rebuild amount by counting changed Hydra jobs.
   1955 x86_64-darwin
   3549 x86_64-linux
```
