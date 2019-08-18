From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Channels not advancing
Date: Sun, 18 Aug 2019 17:32:07 +0000
Message-ID: <66823.c522340347@nixpkgs.nixlore.dev>
In-Reply-To: <66823@nixpkgs.nixlore.dev>
References: <66823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66823#issuecomment-522340347
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sometimes it happens that I see a [job "executing"](https://hydra.nixos.org/machines) for several days, which is clearly some kind of stuck state, and not even cancelling will stop the state (but it removes the job from "queued" status).  Normally Hydra does apply a timeout and cancels stuff &ndash; actually the limit is now often too short for us on some aarch64 builds (ghc, llvm, fortran).
