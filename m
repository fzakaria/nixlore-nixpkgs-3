From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot cross-build Haskell-OpenGL for Android
Date: Sat, 23 Feb 2019 13:49:05 +0000
Message-ID: <56121.c466651172@nixpkgs.nixlore.dev>
In-Reply-To: <56121@nixpkgs.nixlore.dev>
References: <56121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56121#issuecomment-466651172
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> … gives no evaluation errors when I run it on a current version of Nixpkgs `master`.

indeed, it no longer does that here either. Must have been related to `reflex-platform` somehow, or the version of nixpkgs pinned there. So ignore that part, sorry.

So may this all works once #56156 is fixed?
