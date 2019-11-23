From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-wide: inherit yarn2nix from yarn2nix-moretea
Date: Sat, 23 Nov 2019 20:11:57 +0000
Message-ID: <71468.c557829184@nixpkgs.nixlore.dev>
In-Reply-To: <71468@nixpkgs.nixlore.dev>
References: <71468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71468#issuecomment-557829184
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inheriting yarn2nix into the top-level attribute set triggered an IFD-ish issue when building yarn2nix in restricted mode that was fixed in #73911, so rebasing to current master made OfBorg happy  :-)
