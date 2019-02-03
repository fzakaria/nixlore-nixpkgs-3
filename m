From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quodlibet-full fails to install on nixos-unstable
Date: Sun, 03 Feb 2019 11:54:27 +0000
Message-ID: <53938.c460045015@nixpkgs.nixlore.dev>
In-Reply-To: <53938@nixpkgs.nixlore.dev>
References: <53938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53938#issuecomment-460045015
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I managed to build it by setting `installCheckPhase = false;` in an overlay. Works for me, but I wouldn't suggest that this is done in the Hydra build of course!
