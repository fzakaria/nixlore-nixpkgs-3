From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GCC: darwin support
Date: Wed, 22 Jun 2016 02:37:44 +0000
Message-ID: <16355.c227627783@nixpkgs.nixlore.dev>
In-Reply-To: <16355@nixpkgs.nixlore.dev>
References: <16355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16355#issuecomment-227627783
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens Yes, but a lot of Nix scripts just assume it's available because it's in stdenv and there isn't really a good way to check whether it's ELF or Mach-O or whatever.
