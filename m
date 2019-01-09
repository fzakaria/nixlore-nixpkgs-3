From: "regellosigkeitsaxiom" <regellosigkeitsaxiom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: purescript failing to build
Date: Wed, 09 Jan 2019 09:35:04 +0000
Message-ID: <53597.c452631374@nixpkgs.nixlore.dev>
In-Reply-To: <53597@nixpkgs.nixlore.dev>
References: <53597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53597#issuecomment-452631374
X-GitHub-Login: regellosigkeitsaxiom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems `purescript` simply decayed in nixpkgs' snapshot of Haskell packages.
It builds against commit `3516551316301523085a4d7b8bda517ba1706b73`.
As a workaround, it is possible to install it via overlay with pinned nixpkgs.
