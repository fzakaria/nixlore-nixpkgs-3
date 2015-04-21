From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] GNOME 3.16
Date: Tue, 21 Apr 2015 18:28:09 +0000
Message-ID: <7357.c94896684@nixpkgs.nixlore.dev>
In-Reply-To: <7357@nixpkgs.nixlore.dev>
References: <7357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7357#issuecomment-94896684
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman the current build looks fantastic. Would it be easy to set a default background image aswell?

When I take out the `gnome3 = gnome3_16` override (without any further `systemPackages`), there are still a couple of changes, that hint at improvable isolation:
- dconf `0.20.0` is used instead of `0.24.0`
- gnome-common `3.12` is used instead of `3.14`
- vala `23.2` is used instead of `26.2`
