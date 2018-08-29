From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Deprecate platform aliases
Date: Wed, 29 Aug 2018 22:28:42 +0000
Message-ID: <45717.c417127639@nixpkgs.nixlore.dev>
In-Reply-To: <45717@nixpkgs.nixlore.dev>
References: <45717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45717#issuecomment-417127639
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is based on @edolstra's comment here: https://github.com/NixOS/nixpkgs/pull/15799#issuecomment-242747833. So bringing that up again doesn't seem very useful, given that nothing has changed.

Actually, there is now support in Nix 2.0 for sticking the arrays right in bash. Seeing that requiring Nix 2.0+ is something we'll eventually do, we could eventually be in a world without `*Array` where everything indeed works fine, *except* for the uses I'd deprecate. If so, might as well start deprecating now!
