From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cmake: 3.11.2 -> 3.12.1
Date: Mon, 13 Aug 2018 00:02:37 +0000
Message-ID: <44910.c412380833@nixpkgs.nixlore.dev>
In-Reply-To: <44910@nixpkgs.nixlore.dev>
References: <44910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44910#issuecomment-412380833
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From a quick survey:
 - 3.9 is used in Darwin's stdenv bootstrapping with a comment to update the application services patch.
 - 3.10 is used in `kicad` and `kicad-unstable` to work around a breaking change in CMake 3.11

I'm testing removing both of these usages and using 3.12 only.
