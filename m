From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pytest: introduce runTests function
Date: Wed, 02 Jan 2019 12:13:48 +0000
Message-ID: <53142.c450849231@nixpkgs.nixlore.dev>
In-Reply-To: <53142@nixpkgs.nixlore.dev>
References: <53142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53142#issuecomment-450849231
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just two points here:

1. Was there a particular reason not to use a build-support hook? This would allow `overrideAttrs` to work as expected when `disabledTests` becomes an attribute of the derivation.
2. Can we get documentation for this function in the manual?
