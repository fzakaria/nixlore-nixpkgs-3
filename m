From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: builds started failing on Hydra's new hash-named x86 machines
Date: Sun, 07 Jul 2019 08:05:27 +0000
Message-ID: <64126.c508979942@nixpkgs.nixlore.dev>
In-Reply-To: <64126@nixpkgs.nixlore.dev>
References: <64126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64126#issuecomment-508979942
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently this currently blocks larger rebuilds, even with multiple restart attempts, e.g. see [this build](https://hydra.nixos.org/build/95634550#tabs-buildsteps).  /cc @FRidh who deals with staging-next a lot (to know I've posted a thread for this).
