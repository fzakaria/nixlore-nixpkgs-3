From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: regressions due to patchelf: 0.9 -> 0.10
Date: Wed, 03 Jun 2020 18:20:08 +0000
Message-ID: <69213.c638375441@nixpkgs.nixlore.dev>
In-Reply-To: <69213@nixpkgs.nixlore.dev>
References: <69213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69213#issuecomment-638375441
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to hack around some issues in 15bfb6b69; we'll probably want a patchelf release/tarball before merging this to nixpkgs master.  Jobset is running now: https://hydra.nixos.org/eval/1591215?compare=1591203
