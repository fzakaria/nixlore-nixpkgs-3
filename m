From: "caugner" <caugner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud-client: miscellaneous fixes
Date: Fri, 15 Sep 2017 21:56:16 +0000
Message-ID: <29256.c329913536@nixpkgs.nixlore.dev>
In-Reply-To: <29256@nixpkgs.nixlore.dev>
References: <29256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29256#issuecomment-329913536
X-GitHub-Login: caugner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @eqy and @bjornfor!

In general, it would make sense to merge [owncloud-client](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/owncloud-client/default.nix) and [nextcloud-client](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/nextcloud-client/default.nix) in the sense that the *nextcloud-client* config could inherit from the *owncloud-client*. Unfortunately, I don't have the Nix experience to accomplish this.
