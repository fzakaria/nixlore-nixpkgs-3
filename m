From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm-general: Adds Darwin compatibilty
Date: Sun, 15 May 2016 15:47:25 +0000
Message-ID: <15423.c219293352@nixpkgs.nixlore.dev>
In-Reply-To: <15423@nixpkgs.nixlore.dev>
References: <15423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15423#issuecomment-219293352
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An option to use `libc++` in the `cabal` file would make sense, but we’d still need to enable it on Darwin in `nixpkgs`.
