From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make `nix-env -qa` include unfree packages
Date: Wed, 07 Jan 2015 17:04:26 +0000
Message-ID: <5628.c69053709@nixpkgs.nixlore.dev>
In-Reply-To: <5628@nixpkgs.nixlore.dev>
References: <5628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5628#issuecomment-69053709
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- We're less strict than Debian, and GNU still won't consider _them_ free enough.
- Newcomers typically won't know they have to enable anything. They will try to find packages they need, and will report missing them or rather abandon nixpkgs straightaway. (Adding a note to a more visible place in the manual should help that a bit, but still...)

Personally, I believe without this we'll be losing people that e.g. avoid unfree SW but others force them to use skypes and similars. They still need to **explicitly** enable an option, so they won't be just getting them without a warning.
