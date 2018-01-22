From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix does not use binary cache for LibreOffice
Date: Mon, 22 Jan 2018 21:49:19 +0000
Message-ID: <34164.c359577895@nixpkgs.nixlore.dev>
In-Reply-To: <34164@nixpkgs.nixlore.dev>
References: <34164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34164#issuecomment-359577895
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libreoffice` on your claimed revision (5141f28) did **failed** on Hydra: https://hydra.nixos.org/eval/1427782?filter=libreoffice&compare=1427693&full=#tabs-aborted

You are not the only one with that issue: https://groups.google.com/forum/#!topic/nix-devel/yvuWUlhlqSM

You may want e.g. `nix-channel --rollback`, temporarily.
