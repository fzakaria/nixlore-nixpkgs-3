From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Android Studio improvements
Date: Thu, 02 Aug 2018 14:41:45 +0000
Message-ID: <44310.c409950882@nixpkgs.nixlore.dev>
In-Reply-To: <44310@nixpkgs.nixlore.dev>
References: <44310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44310#issuecomment-409950882
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK we don't yet have a good way of deprecating attribute paths in nixpkgs.  (We do for NixOS options.)  I've tried to fight this at some point, but I haven't managed a way (yet).  It usually boils down to the inability to differentiate between explicit usage of an attribute and listing via `nix-env -qa`.
