From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv baseHash
Date: Thu, 23 Jun 2016 13:51:13 +0000
Message-ID: <16452.c228056279@nixpkgs.nixlore.dev>
In-Reply-To: <16452@nixpkgs.nixlore.dev>
References: <16452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16452#issuecomment-228056279
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This function is a misnomer. `baseHash` implies it returns the hash, but it rather returns the name.

The equivalent Nix C++ function is called `storePathToName` BTW.
