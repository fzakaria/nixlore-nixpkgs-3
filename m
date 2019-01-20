From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql: reorganize package and its extensions
Date: Sun, 20 Jan 2019 23:16:46 +0000
Message-ID: <54319.c455912007@nixpkgs.nixlore.dev>
In-Reply-To: <54319@nixpkgs.nixlore.dev>
References: <54319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54319#issuecomment-455912007
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed all my "novelties" and used plain overlays instead. No more fancy "override with default", but at least overrides in overlays work predictably. Ability to override with `//` is preserved, and it would be even more awesome after https://github.com/NixOS/nixpkgs/pull/44196 and https://github.com/NixOS/nixpkgs/pull/54266
