From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: add explicit option to enable (remote) sudo
Date: Wed, 06 Nov 2019 11:25:47 +0000
Message-ID: <71849.c550268364@nixpkgs.nixlore.dev>
In-Reply-To: <71849@nixpkgs.nixlore.dev>
References: <71849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71849#issuecomment-550268364
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: though to be honest I feel it's better to just connect to root directly. Adding sudo is likely to add all sorts of interesting failure modes (e.g. environment variables not being set correctly, etc).
