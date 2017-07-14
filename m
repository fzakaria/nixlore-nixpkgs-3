From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: OpenJDK 9 ea
Date: Fri, 14 Jul 2017 02:58:35 +0000
Message-ID: <27194.c315256794@nixpkgs.nixlore.dev>
In-Reply-To: <27194@nixpkgs.nixlore.dev>
References: <27194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27194#issuecomment-315256794
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@0xABAB since most of your cleanup suggestions aren't specific to 9, I made a new commit https://github.com/NixOS/nixpkgs/pull/27194/commits/f79e71b7651749c9b2fb1994910b28aa50876dda to apply them to `8.nix`, then rebased my work on `9.nix` (still starting w/ a copy of 8) on top of it.  If we should do that cleanup as a separate PR, LMK.
