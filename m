From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable advanced despite timeouts in tested
Date: Thu, 27 Sep 2018 12:41:41 +0000
Message-ID: <47419.c425075685@nixpkgs.nixlore.dev>
In-Reply-To: <47419@nixpkgs.nixlore.dev>
References: <47419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47419#issuecomment-425075685
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume somebody restarted the `tested` job without restarting the constituents. The fact that the former succeeded implies that all its dependencies succeeded as well.
