From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: metrics job: requiring more RAM now
Date: Fri, 13 May 2022 09:36:19 +0000
Message-ID: <52436.c1125850989@nixpkgs.nixlore.dev>
In-Reply-To: <52436@nixpkgs.nixlore.dev>
References: <52436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52436#issuecomment-1125850989
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me reuse this ticket.  8GiB doesn't suffice anymore.
https://hydra.nixos.org/job/nixpkgs/trunk/metrics#tabs-status
https://hydra.nixos.org/job/nixpkgs/trunk/metrics/metric/nix-env.qaDrv.maxresident

This particular HW apparently won't support more RAM, so I'm afraid that we'll be breaking comparability of `*.time`.  I knew this would come eventually, though I thought it would take longer.  (We doubled in about 3.5 years?)  I have a 16G machine at hand that seems suitable if I clean it and set up, so perhaps I'll use that.
