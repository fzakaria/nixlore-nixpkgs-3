From: "philandstuff" <philandstuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] certificate-transparency: remove package
Date: Sun, 19 Jun 2016 19:03:41 +0000
Message-ID: <16308.c227014336@nixpkgs.nixlore.dev>
In-Reply-To: <16308@nixpkgs.nixlore.dev>
References: <16308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16308#issuecomment-227014336
X-GitHub-Login: philandstuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [nixpkgs manual](https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes) says this about `broken`:

> If set to `true`, the package is marked as “broken”, meaning that it won’t show up in `nix-env -qa`, and cannot be built or installed. Such packages should be removed from Nixpkgs eventually unless they are fixed.

Given that I have no intention of fixing this, and I think I was the only person who ever used this package, isn't marking the package as `broken` just delaying the inevitable?
