From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Huge performance regression in NixOS evaluation
Date: Wed, 31 Jul 2019 22:13:17 +0000
Message-ID: <8152.c517042261@nixpkgs.nixlore.dev>
In-Reply-To: <8152@nixpkgs.nixlore.dev>
References: <8152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8152#issuecomment-517042261
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak Don't remember, probably just running nix-instantiate over a list of Git revisions and feeding the result into gnuplot. You can get current data from the `metrics` job on Hydra, e.g. https://hydra.nixos.org/job/nixpkgs/trunk/metrics/metric/nixos.kde.time (showing that KDE evaluation has gone from 1.2s to 6.5s in the last 3 years).
