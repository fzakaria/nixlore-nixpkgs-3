From: "ar1a" <ar1a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: idris package missing gmp.h, can't compile hello world.
Date: Fri, 25 Jan 2019 15:18:18 +0000
Message-ID: <54579.c457606094@nixpkgs.nixlore.dev>
In-Reply-To: <54579@nixpkgs.nixlore.dev>
References: <54579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54579#issuecomment-457606094
X-GitHub-Login: ar1a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/idris-modules/idris-wrapper.nix has gmp added but doesn't have Base or Prelude (which is needed for stuff as simple as `1 + 1`)
