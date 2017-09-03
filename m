From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsWithPackages uses dependencies from wrong package set
Date: Sun, 03 Sep 2017 14:19:56 +0000
Message-ID: <27083.c326807807@nixpkgs.nixlore.dev>
In-Reply-To: <27083@nixpkgs.nixlore.dev>
References: <27083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27083#issuecomment-326807807
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ironically this makes makes letting nix handle the emacs config *less* deterministic than plain ~~use-package~~ ```package-install```. @ttuegel, anything I can provide to help get to the bottom of this?
