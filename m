From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Use Nix-builtin fetchurl where possible
Date: Fri, 01 Jun 2018 22:46:46 +0000
Message-ID: <41147.c394028886@nixpkgs.nixlore.dev>
In-Reply-To: <41147@nixpkgs.nixlore.dev>
References: <41147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41147#issuecomment-394028886
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But none of the fetchurl calls in nixpkgs itself should require authorization. I get why you might want to use bultins:fetchurl or even builtins.fetchurl (which operates at eval time, not build time) in a private project, but what does it matter to nixpkgs?
