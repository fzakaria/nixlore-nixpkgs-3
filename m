From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures: 19.03 edition
Date: Wed, 06 Mar 2019 21:32:48 +0000
Message-ID: <56826.c470285480@nixpkgs.nixlore.dev>
In-Reply-To: <56826@nixpkgs.nixlore.dev>
References: <56826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56826#issuecomment-470285480
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What am I missing?

I can't see ghc for aarch64 among the (explicit) jobs at all in "nixos-type" jobsets, only in "nixpkgs-type" jobsets.  (I don't know why.)  So, paradoxically you can see it in https://hydra.nixos.org/job/nixpkgs/staging-19.03/ghc.aarch64-linux :-)

In any case, let me restart these.  Some bigger builds (e.g. ghc and gfortran) now relatively often time out on aarch64, from what I've seen on Hydra in the past few months.
