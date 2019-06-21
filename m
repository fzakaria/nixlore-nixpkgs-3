From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.gcc8 fails to build on unstable
Date: Fri, 21 Jun 2019 08:22:44 +0000
Message-ID: <63293.c504338762@nixpkgs.nixlore.dev>
In-Reply-To: <63293@nixpkgs.nixlore.dev>
References: <63293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63293#issuecomment-504338762
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does indeed!
Does that mean that `overrideCC` should always be called with `buildPackages`?
