From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-containers: add support for running on non nixos, non systemd machines
Date: Wed, 02 Jan 2019 10:05:21 +0000
Message-ID: <2386.c450825280@nixpkgs.nixlore.dev>
In-Reply-To: <2386@nixpkgs.nixlore.dev>
References: <2386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2386#issuecomment-450825280
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker solution is nice, but not very in-line with currently selected approach. https://github.com/erikarvstedt/extra-container is a step in more convenient way.

I've described in https://github.com/erikarvstedt/extra-container/issues/1 that it is possible to run NixOS containers on Ubuntu, so maybe I should push more here and integrate `extra-container` into current `container.pl`.
