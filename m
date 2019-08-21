From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsl: 2.5 -> 2.6
Date: Wed, 21 Aug 2019 20:03:04 +0000
Message-ID: <67182.c523626495@nixpkgs.nixlore.dev>
In-Reply-To: <67182@nixpkgs.nixlore.dev>
References: <67182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67182#issuecomment-523626495
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the checks NIX_CFLAGS_COMPILE and doCheck instructions to see how it works (in a WIP independant commit).

@GrahamcOfBorg build gsl
