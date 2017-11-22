From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tzdata: Use hard- instead of symbol-linking
Date: Wed, 22 Nov 2017 00:37:35 +0000
Message-ID: <31560.c346206549@nixpkgs.nixlore.dev>
In-Reply-To: <31560@nixpkgs.nixlore.dev>
References: <31560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31560#issuecomment-346206549
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC NARs don't preserve hardlinks, i.e. it's effectively as if you did a plain copy to most users, and the files being hardlinked will depend primarily on user's "optimising" their nix store.  I don't know about any other issues.
