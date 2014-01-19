From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: Add
Date: Sun, 19 Jan 2014 02:42:43 +0000
Message-ID: <1538.c32699561@nixpkgs.nixlore.dev>
In-Reply-To: <1538@nixpkgs.nixlore.dev>
References: <1538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1538#issuecomment-32699561
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@madjar Cool, looks good (haven't tested yet, will try to remember tomorrow). Do you know offhand if instead of a snapshot rust can be built with a full proper rust install? If so at some point we may want to look into bootstrapping like we do with gcc or openjdk (we keep a binary on tarballs.nixos.org and use that to build the package), so we can avoid the patchelf and such. But that's not necessary for an initial contribution, and may not actually be desirable.
