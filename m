From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchurl: support sha512
Date: Wed, 27 Jan 2016 14:34:49 +0000
Message-ID: <12645.c175658314@nixpkgs.nixlore.dev>
In-Reply-To: <12645@nixpkgs.nixlore.dev>
References: <12645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12645#issuecomment-175658314
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe add an assertion into `fetchurl` to check that nix version is high enough? I know the version of the _evaluating_ nix doesn't need to be the version of the _drv-realizing_ nix (which is the interesting version here IMO), but I'd still show a warning at least. EDIT: I prefer to catch problems as early as possible.
