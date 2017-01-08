From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Just strip everything by default, fully tested version :-)
Date: Sun, 08 Jan 2017 17:23:41 +0000
Message-ID: <15339.c271164979@nixpkgs.nixlore.dev>
In-Reply-To: <15339@nixpkgs.nixlore.dev>
References: <15339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15339#issuecomment-271164979
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens: such things are doable without any change to nix.  There's a PR actually https://github.com/NixOS/nixpkgs/pull/15539, but whatever way you implement such a feature, it would always decrease purity, so it's not easy to get consensus on such a thing around NixOS.org.
