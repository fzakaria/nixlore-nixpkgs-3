From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refind: 0.8.4 -> 0.9.2
Date: Sun, 01 Nov 2015 14:20:41 +0000
Message-ID: <10775.c152829282@nixpkgs.nixlore.dev>
In-Reply-To: <10775@nixpkgs.nixlore.dev>
References: <10775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10775#issuecomment-152829282
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact, the documentation says version is an attribute from meta:
https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes

In fact, after an old pull request on mksh, I discussed why the packager modified the expression to put "version" outside mkDerivation. He indicated me the true location of version attribute, and particularly I prefer that way.
