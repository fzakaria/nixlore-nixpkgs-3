From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing man pages for packages with multiple outputs
Date: Sun, 23 Apr 2017 19:36:14 +0000
Message-ID: <24717.c296482996@nixpkgs.nixlore.dev>
In-Reply-To: <24717@nixpkgs.nixlore.dev>
References: <24717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24717#issuecomment-296482996
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I think that's correct, as it's basically always set.  For details see: https://github.com/NixOS/nixpkgs/blob/release-17.03/pkgs/stdenv/generic/default.nix#L303

Documenting stuff can get confusing when you have "internal APIs" that most people don't (need to) use.
