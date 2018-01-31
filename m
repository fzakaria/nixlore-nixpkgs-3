From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tdesktop failed to run
Date: Wed, 31 Jan 2018 18:29:41 +0000
Message-ID: <33729.c362025997@nixpkgs.nixlore.dev>
In-Reply-To: <33729@nixpkgs.nixlore.dev>
References: <33729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33729#issuecomment-362025997
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yegle Just realized I was checking the wrong channel... Of course `nixpkgs-unstable` makes more sense than `nixos-unstable` in your case.

There are actually [multiple daily builds](https://hydra.nixos.org/jobset/nixpkgs/trunk) but all channel-critical tests have to pass before these builds get released to [nixpkgs-channels](https://github.com/NixOS/nixpkgs-channels) (e.g. the [tested](https://hydra.nixos.org/job/nixos/trunk-combined/tested) job for `nixos-unstable`). It is a bit strange though that `nixpkgs-unstable` is currently behind `nixos-unstable` (AFAIK it should normally be the other way around).
