From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrong `self` and `pkgs` names in `all-packages.nix`
Date: Sat, 19 Feb 2022 10:02:12 +0000
Message-ID: <34881.c1045981901@nixpkgs.nixlore.dev>
In-Reply-To: <34881@nixpkgs.nixlore.dev>
References: <34881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34881#issuecomment-1045981901
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bad `self` has been gone for a long time now and could be used instead of `pkgs`. However, we could consider `final` conforming with the enforced naming convention in flake `overlay` attrs.
