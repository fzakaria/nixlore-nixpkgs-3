From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs Contributors Guide refers to unquoted variables
Date: Thu, 29 Jun 2017 08:56:05 +0000
Message-ID: <26951.c311905252@nixpkgs.nixlore.dev>
In-Reply-To: <26951@nixpkgs.nixlore.dev>
References: <26951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26951#issuecomment-311905252
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix does not support arbitrary prefixes, as the ubiquitous use of $out shows. It would be good to have Nix validate the store directory at runtime, though.
