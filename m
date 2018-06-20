From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cryptsetup: 1.7.5 -> 2.0.2
Date: Wed, 20 Jun 2018 14:53:53 +0000
Message-ID: <38382.c398780447@nixpkgs.nixlore.dev>
In-Reply-To: <38382@nixpkgs.nixlore.dev>
References: <38382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38382#issuecomment-398780447
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change broke `nixos-rebuild boot` because `stage-1.nix` no longer compiles.
