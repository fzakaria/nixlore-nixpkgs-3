From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ppl: build error
Date: Tue, 21 Jul 2015 14:12:43 +0000
Message-ID: <8455.c123326508@nixpkgs.nixlore.dev>
In-Reply-To: <8455@nixpkgs.nixlore.dev>
References: <8455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8455#issuecomment-123326508
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This actually fails even on linux [64](http://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.ppl.x86_64-linux) & [32](http://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.ppl.x86_64-linux), perhaps after gcc update. It might be some version mismatch.
