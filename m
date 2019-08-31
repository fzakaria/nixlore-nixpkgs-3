From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackagesNg.telega: Add server binary to the default search path
Date: Sat, 31 Aug 2019 16:26:39 +0000
Message-ID: <67833.c526844220@nixpkgs.nixlore.dev>
In-Reply-To: <67833@nixpkgs.nixlore.dev>
References: <67833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67833#issuecomment-526844220
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should revisit #30705.

It wouldn't hurt, but it should already be handled in site-start.e:

https://github.com/nixos/nixpkgs/blob/master/pkgs/build-support/emacs/wrapper.nix#L134-L136
