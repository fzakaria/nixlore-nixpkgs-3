From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin: old libstdc++ on 10.6 hydra vs new libc++ on 10.9+ machines in the toolchain wreaking havoc
Date: Wed, 25 Mar 2015 17:07:27 +0000
Message-ID: <2593.c86123908@nixpkgs.nixlore.dev>
In-Reply-To: <2593@nixpkgs.nixlore.dev>
References: <2593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2593#issuecomment-86123908
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're now building libc++ as part of our darwin stdenv, so this should no longer be an issue.
