From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env -u replaced go with go-yaml
Date: Mon, 09 Feb 2015 06:54:26 +0000
Message-ID: <6243.c73464873@nixpkgs.nixlore.dev>
In-Reply-To: <6243@nixpkgs.nixlore.dev>
References: <6243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6243#issuecomment-73464873
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is due to the version number being before the rest of the package name. I wonder if nix-env can be made to store attribute names instead of looking up names.
