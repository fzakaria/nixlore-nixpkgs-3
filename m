From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Could we have fetchurl save files which do not match the checksum?
Date: Thu, 25 Jun 2015 16:22:54 +0000
Message-ID: <8493.c115308828@nixpkgs.nixlore.dev>
In-Reply-To: <8493@nixpkgs.nixlore.dev>
References: <8493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8493#issuecomment-115308828
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `nix-prefetch-url` checks certificates, whereas fetchurl doesn't, at least until now (there's WIP to have that);
- for `fetchFromGitHub` and `fetchzip` there's `nix-prefetch-zip`, I think, although it probably still isn't as comfortable to use, unfortunately.
