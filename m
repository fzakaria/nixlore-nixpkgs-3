From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rPackages.XML cannot find xml2-config
Date: Wed, 02 Nov 2016 22:31:26 +0000
Message-ID: <20105.c258019587@nixpkgs.nixlore.dev>
In-Reply-To: <20105@nixpkgs.nixlore.dev>
References: <20105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20105#issuecomment-258019587
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the first point, I expect using the new `overrideAttrs` instead of `overrideDerivation` would solve the problem, though that one is _not_ on 16.09 (but IMO it's non-intrusive enough to get backported).
