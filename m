From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkOverridable: Use functors to allow overridable functions
Date: Mon, 12 Jan 2015 20:36:14 +0000
Message-ID: <5672.c69641012@nixpkgs.nixlore.dev>
In-Reply-To: <5672@nixpkgs.nixlore.dev>
References: <5672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5672#issuecomment-69641012
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra, if we define every Haskell build as a function, then we'll end with 7500 functions + 7500 derivations = 15,000 attributes. Is that going to be more efficient that 7500 derivations plus ~200 overrides?
