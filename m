From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcj: use from gcc6
Date: Sun, 01 Oct 2017 08:54:29 +0000
Message-ID: <29758.c333362788@nixpkgs.nixlore.dev>
In-Reply-To: <29758@nixpkgs.nixlore.dev>
References: <29758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29758#issuecomment-333362788
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, [on Hydra](https://hydra.nixos.org/job/nixpkgs/trunk/gcj.x86_64-darwin) we won't have yet binaries for gcj on darwin, as the jobs get killed after producing 64 MB of log output.
