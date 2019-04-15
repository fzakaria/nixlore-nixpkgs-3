From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] riot-{web,desktop}: 1.0.{6,4} -> 1.0.7
Date: Mon, 15 Apr 2019 13:30:30 +0000
Message-ID: <59604.c483252123@nixpkgs.nixlore.dev>
In-Reply-To: <59604@nixpkgs.nixlore.dev>
References: <59604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59604#issuecomment-483252123
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bachp wrote:
> Why can't we use the same sources for both?

The `riot-web` package is currently based on a prebuilt tarball whereas the `riot-desktop` package needs source files that are not present in that tarball.

We could build `riot-web` from source as well but its build process is quite messy (see https://github.com/NixOS/nixpkgs/pull/57838#issuecomment-473959486).
