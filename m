From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_12: disable flakey TestGcSys test
Date: Wed, 09 Oct 2019 10:11:44 +0000
Message-ID: <70368.c539935553@nixpkgs.nixlore.dev>
In-Reply-To: <70368@nixpkgs.nixlore.dev>
References: <70368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70368#issuecomment-539935553
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch re-enabled that test on aarch64, and that also seems [green on Hydra](https://hydra.nixos.org/eval/1547637#tabs-now-succeed) :chart_with_upwards_trend:
