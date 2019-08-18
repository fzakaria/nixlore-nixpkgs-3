From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Channels not advancing
Date: Sun, 18 Aug 2019 19:01:48 +0000
Message-ID: <66823.c522346557@nixpkgs.nixlore.dev>
In-Reply-To: <66823@nixpkgs.nixlore.dev>
References: <66823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66823#issuecomment-522346557
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC we can increase timeouts per-job from the nix expressions, so I suppose we'll do that for some of the expensive builds, regardless of platform.  _We might also mark them as big-parallel, but that won't make much difference on our current Hydra setup._
