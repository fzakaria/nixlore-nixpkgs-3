From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix run nixpkgs.nix-info -c nix-info -m: Assertion `size_ < capacity_' failed
Date: Mon, 06 Jan 2020 10:56:03 +0000
Message-ID: <72034.c571095722@nixpkgs.nixlore.dev>
In-Reply-To: <72034@nixpkgs.nixlore.dev>
References: <72034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72034#issuecomment-571095722
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm yeah, apparently it was reverted (dce9dfaa9809b3e2d3a564b4b590b1e59a9a6103) but then reapplied (88ed1af71433a8415f7c466e4d46da9764475dda).
