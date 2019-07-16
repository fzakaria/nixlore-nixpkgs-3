From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra can't evaluate nixos:trunk-combined
Date: Tue, 16 Jul 2019 17:46:56 +0000
Message-ID: <64929.c511917710@nixpkgs.nixlore.dev>
In-Reply-To: <64929@nixpkgs.nixlore.dev>
References: <64929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64929#issuecomment-511917710
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[In metrics](https://hydra.nixos.org/job/nixpkgs/trunk/metrics#tabs-charts) I can't see any recent anomaly around memory consumption, so I expect it's either something around NixOS stuff (like OS, tests, etc.)... or we just very slowly got over the limit.
