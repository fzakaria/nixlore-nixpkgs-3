From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: fix build for aarch64
Date: Sat, 25 Apr 2020 09:06:57 +0000
Message-ID: <84693.c619347476@nixpkgs.nixlore.dev>
In-Reply-To: <84693@nixpkgs.nixlore.dev>
References: <84693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84693#issuecomment-619347476
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased.

I also verified that this works correctly on an arm machine (specifically one of the `a1.medium` instances on ec2, using the nix package manager but not nixos).

`k3s server` ran and deployed the default components successfully, so this package seems to get everything packaged together correctly for arm too.
