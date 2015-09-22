From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin-developer-edition-launcher: init at 1.0.0
Date: Tue, 22 Sep 2015 15:39:23 +0000
Message-ID: <9995.c142327308@nixpkgs.nixlore.dev>
In-Reply-To: <9995@nixpkgs.nixlore.dev>
References: <9995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9995#issuecomment-142327308
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm :-1: on this because:
- Nixpkgs is a collection of packages, not scripts to download packages via non-Nix mechanisms.
- Nixpkgs should contain stable releases, not daily unstable releases.

Which is not to say that this script is not useful, but it shouldn't be part of Nixpkgs.
