From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Minimal: Add top-level for a minimal Python 3 build
Date: Sat, 17 Aug 2019 16:11:31 +0000
Message-ID: <66762.r276242376@nixpkgs.nixlore.dev>
In-Reply-To: <66762@nixpkgs.nixlore.dev>
References: <66762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66762#pullrequestreview-276242376
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Do you have a specific case in Nixpkgs in mind where you want to use this? In the past "crippled" versions were removed because of the confusion they could cause. Having `tkinter` in a separate package was a compromise for having a decent closure size. See
https://github.com/NixOS/nixpkgs/issues/19255

Consider also the name for when people do use `nix-env -i`. 

Note there is also the `boot.nix`, though that is specifically for Darwin for bootstrapping.
