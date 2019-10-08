From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtbase: Build all QPA backends by default
Date: Tue, 08 Oct 2019 18:02:32 +0000
Message-ID: <70550.c539632436@nixpkgs.nixlore.dev>
In-Reply-To: <70550@nixpkgs.nixlore.dev>
References: <70550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70550#issuecomment-539632436
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you check closure size?

@ttuegel Yes I did! The `out` output is increased by 2M and `bin` is increased by 1M with no extra runtime dependencies.
