From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build fails with compilation error: webkit-2.4.11
Date: Wed, 25 Oct 2017 08:04:09 +0000
Message-ID: <30782.c339248702@nixpkgs.nixlore.dev>
In-Reply-To: <30782@nixpkgs.nixlore.dev>
References: <30782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30782#issuecomment-339248702
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed in #30623 which hasn't hit ```nixpkgs-unstable``` yet.

You *really* shouldn't be using a browser that depends on ```webkitgtk24```.
