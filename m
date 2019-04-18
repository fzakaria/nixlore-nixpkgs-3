From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: fix steamrt trying to use a missing setup.sh
Date: Thu, 18 Apr 2019 03:31:55 +0000
Message-ID: <59326.c484342962@nixpkgs.nixlore.dev>
In-Reply-To: <59326@nixpkgs.nixlore.dev>
References: <59326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59326#issuecomment-484342962
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like it hasn't made its way into nixos-unstable yet, but it does show up in the nixos-unstable-small channel if you want to try that one.  Personally I just cherry-picked the commit onto a local checkout of nixos-unstable (from https://github.com/NixOS/nixpkgs-channels)
