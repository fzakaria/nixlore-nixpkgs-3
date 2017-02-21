From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos.cjdns: allow multiple cjdns networks and multiple UDP/ETH interfaces per network
Date: Tue, 21 Feb 2017 12:01:48 +0000
Message-ID: <22637.c281324934@nixpkgs.nixlore.dev>
In-Reply-To: <22637@nixpkgs.nixlore.dev>
References: <22637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22637#issuecomment-281324934
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

People interested in cjdns: the current version in master [is incompatible](http://hydra.nixos.org/build/49069698) with [glibc-2.25](https://github.com/NixOS/nixpkgs/issues/22874) due to defining a symbol that glibc now started exporting.  I would like to have glibc-2.25 in 17.03 when it gets branched (in a week).
