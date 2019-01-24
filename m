From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] all-packages.nix: Use pkgs ("self") instead of res (next stage super)
Date: Thu, 24 Jan 2019 10:47:55 +0000
Message-ID: <51527.c457153215@nixpkgs.nixlore.dev>
In-Reply-To: <51527@nixpkgs.nixlore.dev>
References: <51527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51527#issuecomment-457153215
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst you can arrange it such that it is, but I don't know whether that's an improvement. It may make conforming with nbp's security idea easier, but otherwise it just obfuscates the still existing possibility of depending on arbitrary parts of the final package set.
