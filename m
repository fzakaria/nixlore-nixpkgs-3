From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch-shebangs: respect cross compilation
Date: Tue, 25 Sep 2018 18:28:05 +0000
Message-ID: <43833.c424451574@nixpkgs.nixlore.dev>
In-Reply-To: <43833@nixpkgs.nixlore.dev>
References: <43833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43833#issuecomment-424451574
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we revert this?

Staging has been broken for almost a month and this causes problems on both linux (/bin/sh) and (boostrap-tools) for everything that's built using a bootstrap stdenv. The only workaround I found implies overriding almost every package in the stdenv which is not maintainable.
