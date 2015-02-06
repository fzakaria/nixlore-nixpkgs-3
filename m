From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Better documentation for python.buildEnv / virtualenv
Date: Fri, 06 Feb 2015 13:14:40 +0000
Message-ID: <5623.c73234416@nixpkgs.nixlore.dev>
In-Reply-To: <5623@nixpkgs.nixlore.dev>
References: <5623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5623#issuecomment-73234416
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cillianderoiste sounds like a good thing to add to nix-shell, --persistent which would create a ./nix-shell-env.sh script or something like that and a GC root for the environment, or maybe add it to the nix-env managed stuff. Imperative environment building.
