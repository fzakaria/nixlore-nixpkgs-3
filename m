From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] home-assistant: 2026.12.1 -> 2026.12.2
Date: Mon, 14 Dec 2026 20:00:40 +0000
Message-ID: <600547.c7712119597@nixpkgs.nixlore.dev>
In-Reply-To: <600547@nixpkgs.nixlore.dev>
References: <600547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600547#issuecomment-7712119597
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://github.com/NixOS/nixpkgs/pull/602452 the orjson vulnerability no longer affects the home-assistant package on NixOS 26.11, even before https://github.com/NixOS/nixpkgs/pull/601514 reaches the channel. However, users won't have access to Home Assistant Link.
Note that using the home-assistant package from the stable branch is not recommended because we cannot backport the large amount of Python package updates needed to update home-assistant there. See https://wiki.nixos.org/wiki/Home_Assistant#Tracking_the_latest_release for how to use the home-assistant package from nixos-unstable instead,
